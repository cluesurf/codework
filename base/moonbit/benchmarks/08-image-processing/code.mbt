fn is_pnm_space(b : Int) -> Bool {
  b == 32 || b == 9 || b == 10 || b == 13
}

fn clamp_int(v : Int, lo : Int, hi : Int) -> Int {
  if v < lo {
    lo
  } else if v > hi {
    hi
  } else {
    v
  }
}

fn parse_int_opt(s : String) -> Int? {
  let len = s.length()
  if len == 0 {
    return None
  }
  let mut i = 0
  let mut neg = false
  let first = s.code_unit_at(0).to_int()
  if first == 45 {
    neg = true
    i = 1
  } else if first == 43 {
    i = 1
  }
  if i >= len {
    return None
  }
  let mut val = 0
  while i < len {
    let c = s.code_unit_at(i).to_int()
    if c < 48 || c > 57 {
      return None
    }
    val = val * 10 + (c - 48)
    i = i + 1
  }
  Some(if neg { -val } else { val })
}

pub fn parse_p6_header(raw : Bytes) -> (Int, Int, Int) {
  let len = raw.length()
  let mut i = 0
  let tokens : Array[String] = []
  while tokens.length() < 4 && i < len {
    while i < len && is_pnm_space(raw[i].to_int()) {
      i = i + 1
    }
    if i < len && raw[i].to_int() == 35 {
      while i < len && raw[i].to_int() != 10 {
        i = i + 1
      }
      continue
    }
    let start = i
    let sb = StringBuilder::new()
    while i < len {
      let b = raw[i].to_int()
      if is_pnm_space(b) || b == 35 {
        break
      }
      sb.write_char(b.unsafe_to_char())
      i = i + 1
    }
    if i > start {
      tokens.push(sb.to_string())
    }
  }

  if tokens.length() < 4 || tokens[0] != "P6" {
    abort("Invalid P6 PPM header")
  }
  let width = match parse_int_opt(tokens[1]) {
    Some(v) => v
    None => abort("Invalid P6 width")
  }
  let height = match parse_int_opt(tokens[2]) {
    Some(v) => v
    None => abort("Invalid P6 height")
  }
  let maxval = match parse_int_opt(tokens[3]) {
    Some(v) => v
    None => abort("Invalid P6 maxval")
  }
  if maxval != 255 {
    abort("Unsupported maxval: \{maxval}")
  }
  (width, height, i + 1)
}

pub struct ImageResult {
  pgm_bytes : Bytes
  min_byte : Int
  max_byte : Int
  mean : Double
  sum : Int64
}

pub fn process_image(raw : Bytes, out_w : Int, out_h : Int) -> ImageResult {
  let (in_w, in_h, data_offset) = parse_p6_header(raw)
  let in_count = in_w * in_h
  if raw.length() < data_offset + in_count * 3 {
    abort("Truncated P6 pixel payload")
  }

  let gray = FixedArray::make(in_count, 0.0)
  for i = 0; i < in_count; i = i + 1 {
    let p = data_offset + i * 3
    let r = raw[p].to_int().to_double()
    let g = raw[p + 1].to_int().to_double()
    let b = raw[p + 2].to_int().to_double()
    gray[i] = 0.299 * r + 0.587 * g + 0.114 * b
  }

  let out_count = out_w * out_h
  let resized = FixedArray::make(out_count, 0.0)
  for dy = 0; dy < out_h; dy = dy + 1 {
    let sy = if out_h > 1 {
      dy.to_double() * (in_h - 1).to_double() / (out_h - 1).to_double()
    } else {
      0.0
    }
    let y0 = sy.floor().to_int()
    let y1 = clamp_int(y0 + 1, 0, in_h - 1)
    let fy = sy - y0.to_double()
    let row_off = dy * out_w
    for dx = 0; dx < out_w; dx = dx + 1 {
      let sx = if out_w > 1 {
        dx.to_double() * (in_w - 1).to_double() / (out_w - 1).to_double()
      } else {
        0.0
      }
      let x0 = sx.floor().to_int()
      let x1 = clamp_int(x0 + 1, 0, in_w - 1)
      let fx = sx - x0.to_double()
      let v00 = gray[y0 * in_w + x0]
      let v10 = gray[y0 * in_w + x1]
      let v01 = gray[y1 * in_w + x0]
      let v11 = gray[y1 * in_w + x1]
      resized[row_off + dx] = (1.0 - fx) * (1.0 - fy) * v00 +
        fx * (1.0 - fy) * v10 +
        (1.0 - fx) * fy * v01 +
        fx * fy * v11
    }
  }

  let weights = [1.0, 4.0, 6.0, 4.0, 1.0]
  let blurred = FixedArray::make(out_count, 0.0)
  let max_x = out_w - 1
  let max_y = out_h - 1

  for y = 0; y < out_h; y = y + 1 {
    let row_off = y * out_w
    for x = 0; x < out_w; x = x + 1 {
      let mut acc = 0.0
      for ky = -2; ky <= 2; ky = ky + 1 {
        let sy = clamp_int(y + ky, 0, max_y)
        let wy = weights[ky + 2]
        let src_off = sy * out_w
        for kx = -2; kx <= 2; kx = kx + 1 {
          let sx = clamp_int(x + kx, 0, max_x)
          acc = acc + resized[src_off + sx] * wy * weights[kx + 2]
        }
      }
      blurred[row_off + x] = acc / 256.0
    }
  }

  let edges = FixedArray::make(out_count, 0.0)
  let mut min_v = 1.0e308
  let mut max_v = -1.0e308

  for y = 0; y < out_h; y = y + 1 {
    let ym1 = clamp_int(y - 1, 0, max_y) * out_w
    let y0 = y * out_w
    let yp1 = clamp_int(y + 1, 0, max_y) * out_w
    for x = 0; x < out_w; x = x + 1 {
      let xm1 = clamp_int(x - 1, 0, max_x)
      let xp1 = clamp_int(x + 1, 0, max_x)
      let gx = -blurred[ym1 + xm1] +
        blurred[ym1 + xp1] -
        2.0 * blurred[y0 + xm1] +
        2.0 * blurred[y0 + xp1] -
        blurred[yp1 + xm1] +
        blurred[yp1 + xp1]
      let gy = -blurred[ym1 + xm1] -
        2.0 * blurred[ym1 + x] -
        blurred[ym1 + xp1] +
        blurred[yp1 + xm1] +
        2.0 * blurred[yp1 + x] +
        blurred[yp1 + xp1]
      let mag = (gx * gx + gy * gy).sqrt()
      edges[y0 + x] = mag
      if mag < min_v {
        min_v = mag
      }
      if mag > max_v {
        max_v = mag
      }
    }
  }

  let header = "P5\n\{out_w} \{out_h}\n255\n"
  let hdr_len = header.length()
  let out_bytes = FixedArray::make(hdr_len + out_count, b'\x00')
  for i = 0; i < hdr_len; i = i + 1 {
    out_bytes[i] = header.code_unit_at(i).to_int().to_byte()
  }

  let span = max_v - min_v
  let mut min_byte = 255
  let mut max_byte = 0
  let mut sum : Int64 = 0L

  for i = 0; i < out_count; i = i + 1 {
    let val = if span < 1.0e-12 {
      0
    } else {
      let scaled = ((edges[i] - min_v) * 255.0 / span + 0.5).floor().to_int()
      clamp_int(scaled, 0, 255)
    }
    out_bytes[hdr_len + i] = val.to_byte()
    if val < min_byte {
      min_byte = val
    }
    if val > max_byte {
      max_byte = val
    }
    sum = sum + val.to_int64()
  }

  let mean = sum.to_double() / out_count.to_double()
  { pgm_bytes: Bytes::from_array(out_bytes[:]), min_byte, max_byte, mean, sum }
}
