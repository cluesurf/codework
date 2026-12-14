struct ImageResult
  getter header : String
  getter pixels : Bytes
  getter width : Int32
  getter height : Int32
  getter min_byte : Int32
  getter max_byte : Int32
  getter mean : Float64
  getter total : Int64

  def initialize(
    @header : String,
    @pixels : Bytes,
    @width : Int32,
    @height : Int32,
    @min_byte : Int32,
    @max_byte : Int32,
    @mean : Float64,
    @total : Int64
  )
  end
end

def clamp_int(value : Int32, lo : Int32, hi : Int32) : Int32
  return lo if value < lo
  return hi if value > hi

  value
end

def parse_p6_header(buf : Bytes) : Tuple(Int32, Int32, Int32)
  length = buf.size
  i = 0
  tokens = [] of String

  while tokens.size < 4 && i < length
    while i < length
      b = buf[i]
      break unless b == 32_u8 || b == 9_u8 || b == 10_u8 || b == 13_u8

      i += 1
    end
    if i < length && buf[i] == 35_u8
      while i < length && buf[i] != 10_u8
        i += 1
      end
      next
    end
    start = i
    while i < length
      b = buf[i]
      break if b == 32_u8 || b == 9_u8 || b == 10_u8 || b == 13_u8 || b == 35_u8

      i += 1
    end
    if i > start
      tokens << String.new(buf[start, i - start])
    end
  end

  if tokens.size < 4 || tokens[0] != "P6" || tokens[3].to_i != 255
    raise ArgumentError.new("Expected binary P6 PPM with maxval 255")
  end

  {tokens[1].to_i, tokens[2].to_i, i + 1}
end

def process_image(raw : Bytes, out_w : Int32, out_h : Int32) : ImageResult
  in_w, in_h, offset = parse_p6_header(raw)
  in_pixels = in_w * in_h

  if raw.size < offset + in_pixels * 3
    raise ArgumentError.new("Truncated P6 pixel payload")
  end

  gray = Slice(Float64).new(in_pixels, 0.0_f64)
  p = offset
  in_pixels.times do |i|
    gray[i] = 0.299 * raw[p].to_f64 + 0.587 * raw[p + 1].to_f64 + 0.114 * raw[p + 2].to_f64
    p += 3
  end

  out_pixels = out_w * out_h
  resized = Slice(Float64).new(out_pixels, 0.0_f64)
  sx_x0 = Slice(Int32).new(out_w, 0)
  sx_x1 = Slice(Int32).new(out_w, 0)
  sx_om = Slice(Float64).new(out_w, 0.0_f64)
  sx_fx = Slice(Float64).new(out_w, 0.0_f64)

  out_w.times do |dx|
    sx = out_w > 1 ? (dx * (in_w - 1)).to_f64 / (out_w - 1) : 0.0
    x0 = sx.floor.to_i
    x1 = x0 + 1 < in_w ? x0 + 1 : in_w - 1
    fx = sx - x0
    sx_x0[dx] = x0
    sx_x1[dx] = x1
    sx_om[dx] = 1.0 - fx
    sx_fx[dx] = fx
  end

  out_h.times do |dy|
    sy = out_h > 1 ? (dy * (in_h - 1)).to_f64 / (out_h - 1) : 0.0
    y0 = sy.floor.to_i
    y1 = y0 + 1 < in_h ? y0 + 1 : in_h - 1
    fy = sy - y0
    one_m_fy = 1.0 - fy
    row0 = y0 * in_w
    row1 = y1 * in_w
    dst_row = dy * out_w
    out_w.times do |dx|
      x0 = sx_x0[dx]
      x1 = sx_x1[dx]
      omx = sx_om[dx]
      fx = sx_fx[dx]
      resized[dst_row + dx] =
        omx * one_m_fy * gray[row0 + x0] +
        fx * one_m_fy * gray[row0 + x1] +
        omx * fy * gray[row1 + x0] +
        fx * fy * gray[row1 + x1]
    end
  end

  xm2 = Slice(Int32).new(out_w) { |x| clamp_int(x - 2, 0, out_w - 1) }
  xm1 = Slice(Int32).new(out_w) { |x| clamp_int(x - 1, 0, out_w - 1) }
  xp1 = Slice(Int32).new(out_w) { |x| clamp_int(x + 1, 0, out_w - 1) }
  xp2 = Slice(Int32).new(out_w) { |x| clamp_int(x + 2, 0, out_w - 1) }

  horiz = Slice(Float64).new(out_pixels, 0.0_f64)
  out_h.times do |y|
    row = y * out_w
    out_w.times do |x|
      horiz[row + x] =
        resized[row + xm2[x]] +
        4.0 * resized[row + xm1[x]] +
        6.0 * resized[row + x] +
        4.0 * resized[row + xp1[x]] +
        resized[row + xp2[x]]
    end
  end

  blurred = Slice(Float64).new(out_pixels, 0.0_f64)
  inv_256 = 1.0 / 256.0
  out_h.times do |y|
    ym2 = clamp_int(y - 2, 0, out_h - 1) * out_w
    ym1 = clamp_int(y - 1, 0, out_h - 1) * out_w
    y0 = y * out_w
    yp1 = clamp_int(y + 1, 0, out_h - 1) * out_w
    yp2 = clamp_int(y + 2, 0, out_h - 1) * out_w
    out_w.times do |x|
      blurred[y0 + x] = (
        horiz[ym2 + x] +
        4.0 * horiz[ym1 + x] +
        6.0 * horiz[y0 + x] +
        4.0 * horiz[yp1 + x] +
        horiz[yp2 + x]
      ) * inv_256
    end
  end

  edges = Slice(Float64).new(out_pixels, 0.0_f64)
  min_val = Float64::INFINITY
  max_val = -Float64::INFINITY
  out_h.times do |y|
    ym1 = clamp_int(y - 1, 0, out_h - 1) * out_w
    y0 = y * out_w
    yp1 = clamp_int(y + 1, 0, out_h - 1) * out_w
    out_w.times do |x|
      l = xm1[x]
      r = xp1[x]
      tl = blurred[ym1 + l]
      tc = blurred[ym1 + x]
      tr = blurred[ym1 + r]
      ml = blurred[y0 + l]
      mr = blurred[y0 + r]
      bl = blurred[yp1 + l]
      bc = blurred[yp1 + x]
      br = blurred[yp1 + r]
      gx = -tl + tr - 2.0 * ml + 2.0 * mr - bl + br
      gy = -tl - 2.0 * tc - tr + bl + 2.0 * bc + br
      mag = Math.hypot(gx, gy)
      edges[y0 + x] = mag
      min_val = mag if mag < min_val
      max_val = mag if mag > max_val
    end
  end

  pixels = Bytes.new(out_pixels, 0_u8)
  span = max_val - min_val
  min_byte = 255
  max_byte = 0
  total = 0_i64

  if span < 1e-12
    min_byte = 0
    max_byte = 0
  else
    scale = 255.0 / span
    out_pixels.times do |i|
      val = clamp_int(((edges[i] - min_val) * scale + 0.5).floor.to_i, 0, 255)
      pixels[i] = val.to_u8
      min_byte = val if val < min_byte
      max_byte = val if val > max_byte
      total += val
    end
  end

  header = "P5\n#{out_w} #{out_h}\n255\n"
  mean = total.to_f64 / out_pixels
  ImageResult.new(header, pixels, out_w, out_h, min_byte, max_byte, mean, total)
end
