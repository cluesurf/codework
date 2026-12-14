def clamp_int(value, lo, hi)
  return lo if value < lo
  return hi if value > hi

  value
end

def parse_p6_header(buf)
  length = buf.bytesize
  i = 0
  tokens = []
  while tokens.length < 4 && i < length
    while i < length
      b = buf.getbyte(i)
      break unless b == 32 || b == 9 || b == 10 || b == 13

      i += 1
    end
    if i < length && buf.getbyte(i) == 35
      i += 1 while i < length && buf.getbyte(i) != 10
      next
    end
    start = i
    while i < length
      b = buf.getbyte(i)
      break if b == 32 || b == 9 || b == 10 || b == 13 || b == 35

      i += 1
    end
    tokens << buf.byteslice(start, i - start) if i > start
  end

  if tokens.length < 4 || tokens[0] != 'P6' || tokens[3].to_i != 255
    raise 'Expected binary P6 PPM with maxval 255'
  end

  [tokens[1].to_i, tokens[2].to_i, i + 1]
end

if ARGV.length < 4
  warn 'Usage: main.rb <input_ppm> <output_pgm> <out_width> <out_height> [workers]'
  exit 1
end

input_path = ARGV[0]
output_path = ARGV[1]
out_w = ARGV[2].to_i
out_h = ARGV[3].to_i

raw = File.binread(input_path)
in_w, in_h, offset = parse_p6_header(raw)
in_pixels = in_w * in_h

gray = Array.new(in_pixels, 0.0)
p = offset
i = 0
while i < in_pixels
  gray[i] = 0.299 * raw.getbyte(p) + 0.587 * raw.getbyte(p + 1) + 0.114 * raw.getbyte(p + 2)
  p += 3
  i += 1
end

out_pixels = out_w * out_h
resized = Array.new(out_pixels, 0.0)
sx_x0 = Array.new(out_w)
sx_x1 = Array.new(out_w)
sx_om = Array.new(out_w)
sx_fx = Array.new(out_w)

dx = 0
while dx < out_w
  sx = out_w > 1 ? (dx * (in_w - 1)).to_f / (out_w - 1) : 0.0
  x0 = sx.floor
  x1 = x0 + 1 < in_w ? x0 + 1 : in_w - 1
  fx = sx - x0
  sx_x0[dx] = x0
  sx_x1[dx] = x1
  sx_om[dx] = 1.0 - fx
  sx_fx[dx] = fx
  dx += 1
end

dy = 0
while dy < out_h
  sy = out_h > 1 ? (dy * (in_h - 1)).to_f / (out_h - 1) : 0.0
  y0 = sy.floor
  y1 = y0 + 1 < in_h ? y0 + 1 : in_h - 1
  fy = sy - y0
  one_m_fy = 1.0 - fy
  row0 = y0 * in_w
  row1 = y1 * in_w
  dst_row = dy * out_w
  dx = 0
  while dx < out_w
    x0 = sx_x0[dx]
    x1 = sx_x1[dx]
    omx = sx_om[dx]
    fx = sx_fx[dx]
    resized[dst_row + dx] =
      omx * one_m_fy * gray[row0 + x0] +
      fx * one_m_fy * gray[row0 + x1] +
      omx * fy * gray[row1 + x0] +
      fx * fy * gray[row1 + x1]
    dx += 1
  end
  dy += 1
end

xm2 = Array.new(out_w) { |x| clamp_int(x - 2, 0, out_w - 1) }
xm1 = Array.new(out_w) { |x| clamp_int(x - 1, 0, out_w - 1) }
xp1 = Array.new(out_w) { |x| clamp_int(x + 1, 0, out_w - 1) }
xp2 = Array.new(out_w) { |x| clamp_int(x + 2, 0, out_w - 1) }

horiz = Array.new(out_pixels, 0.0)
y = 0
while y < out_h
  row = y * out_w
  x = 0
  while x < out_w
    horiz[row + x] =
      resized[row + xm2[x]] +
      4.0 * resized[row + xm1[x]] +
      6.0 * resized[row + x] +
      4.0 * resized[row + xp1[x]] +
      resized[row + xp2[x]]
    x += 1
  end
  y += 1
end

blurred = Array.new(out_pixels, 0.0)
inv_256 = 1.0 / 256.0
y = 0
while y < out_h
  ym2 = clamp_int(y - 2, 0, out_h - 1) * out_w
  ym1 = clamp_int(y - 1, 0, out_h - 1) * out_w
  y0 = y * out_w
  yp1 = clamp_int(y + 1, 0, out_h - 1) * out_w
  yp2 = clamp_int(y + 2, 0, out_h - 1) * out_w
  x = 0
  while x < out_w
    blurred[y0 + x] = (
      horiz[ym2 + x] +
      4.0 * horiz[ym1 + x] +
      6.0 * horiz[y0 + x] +
      4.0 * horiz[yp1 + x] +
      horiz[yp2 + x]
    ) * inv_256
    x += 1
  end
  y += 1
end

edges = Array.new(out_pixels, 0.0)
min_val = Float::INFINITY
max_val = -Float::INFINITY
y = 0
while y < out_h
  ym1 = clamp_int(y - 1, 0, out_h - 1) * out_w
  y0 = y * out_w
  yp1 = clamp_int(y + 1, 0, out_h - 1) * out_w
  x = 0
  while x < out_w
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
    x += 1
  end
  y += 1
end

pixels = Array.new(out_pixels, 0)
span = max_val - min_val
min_byte = 255
max_byte = 0
total = 0

if span < 1e-12
  min_byte = 0
  max_byte = 0
else
  scale = 255.0 / span
  i = 0
  while i < out_pixels
    val = ((edges[i] - min_val) * scale + 0.5).floor
    val = 0 if val < 0
    val = 255 if val > 255
    pixels[i] = val
    min_byte = val if val < min_byte
    max_byte = val if val > max_byte
    total += val
    i += 1
  end
end

header = "P5\n#{out_w} #{out_h}\n255\n".b
File.binwrite(output_path, header + pixels.pack('C*'))

mean = total.to_f / out_pixels
puts format('dimensions %dx%d min %d max %d mean %.4f sum %d', out_w, out_h, min_byte, max_byte, mean, total)
