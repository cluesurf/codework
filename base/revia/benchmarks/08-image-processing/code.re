re 0.1 compact
// Authored from upstream Revia documentation awaiting maintainer execution verification.
// Five-stage P6 PPM to P5 PGM numerical image processing pipeline.

unit @image_processing

type @HeaderInfo = record {
  width: int,
  height: int,
  offset: int
}

type @ProcessedImage = record {
  pgm_bytes: bytes,
  width: int,
  height: int,
  minimum_byte: int,
  maximum_byte: int,
  mean: float64,
  sum: int
}

fn @clamp_int(%value: int, %low: int, %high: int) -> int {
  if %value < %low { return %low }
  if %value > %high { return %high }
  return %value
}

fn @parse_p6_header(%raw: bytes) -> @HeaderInfo {
  %n = bytes.length(%raw)
  %i = 0
  %tokens = list.empty()
  loop while list.length(%tokens) < 4 && %i < %n {
    loop while %i < %n && (bytes.at(%raw, %i) == 32 || bytes.at(%raw, %i) == 9 || bytes.at(%raw, %i) == 10 || bytes.at(%raw, %i) == 13) {
      %i = %i + 1
    }
    if %i < %n && bytes.at(%raw, %i) == 35 {
      loop while %i < %n && bytes.at(%raw, %i) != 10 { %i = %i + 1 }
    } else {
      %start = %i
      loop while %i < %n && bytes.at(%raw, %i) != 32 && bytes.at(%raw, %i) != 9 && bytes.at(%raw, %i) != 10 && bytes.at(%raw, %i) != 13 && bytes.at(%raw, %i) != 35 {
        %i = %i + 1
      }
      if %i > %start {
        %tokens = list.push(%tokens, text.from_ascii(bytes.slice(%raw, %start, %i)))
      }
    }
  }

  %width = match int.parse(list.get(%tokens, 1)) { ok(%v) => %v  err(_) => 0 }
  %height = match int.parse(list.get(%tokens, 2)) { ok(%v) => %v  err(_) => 0 }
  return @HeaderInfo { width: %width, height: %height, offset: %i + 1 }
}

fn @process_image(%raw: bytes, %out_width: int, %out_height: int) -> @ProcessedImage {
  %header = @parse_p6_header(%raw)
  %in_width = %header.width
  %in_height = %header.height
  %in_count = %in_width * %in_height
  %out_count = %out_width * %out_height

  %gray = list.fill(%in_count, 0.0)
  %i = 0
  loop while %i < %in_count {
    %p = %header.offset + %i * 3
    %g = 0.299 * float64.from_int(bytes.at(%raw, %p))
      + 0.587 * float64.from_int(bytes.at(%raw, %p + 1))
      + 0.114 * float64.from_int(bytes.at(%raw, %p + 2))
    %gray = list.set(%gray, %i, %g)
    %i = %i + 1
  }

  %resized = list.fill(%out_count, 0.0)
  %dy = 0
  loop while %dy < %out_height {
    %sy = if %out_height > 1 { float64.from_int(%dy * (%in_height - 1)) / float64.from_int(%out_height - 1) } else { 0.0 }
    %y0 = math.floor_int(%sy)
    %y1 = @clamp_int(%y0 + 1, 0, %in_height - 1)
    %fy = %sy - float64.from_int(%y0)
    %dx = 0
    loop while %dx < %out_width {
      %sx = if %out_width > 1 { float64.from_int(%dx * (%in_width - 1)) / float64.from_int(%out_width - 1) } else { 0.0 }
      %x0 = math.floor_int(%sx)
      %x1 = @clamp_int(%x0 + 1, 0, %in_width - 1)
      %fx = %sx - float64.from_int(%x0)
      %blended = (1.0 - %fx) * (1.0 - %fy) * list.get(%gray, %y0 * %in_width + %x0)
        + %fx * (1.0 - %fy) * list.get(%gray, %y0 * %in_width + %x1)
        + (1.0 - %fx) * %fy * list.get(%gray, %y1 * %in_width + %x0)
        + %fx * %fy * list.get(%gray, %y1 * %in_width + %x1)
      %resized = list.set(%resized, %dy * %out_width + %dx, %blended)
      %dx = %dx + 1
    }
    %dy = %dy + 1
  }

  %weights = [1.0, 4.0, 6.0, 4.0, 1.0]
  %blurred = list.fill(%out_count, 0.0)
  %y = 0
  loop while %y < %out_height {
    %x = 0
    loop while %x < %out_width {
      %acc = 0.0
      %ky = -2
      loop while %ky <= 2 {
        %sy_i = @clamp_int(%y + %ky, 0, %out_height - 1)
        %wy = list.get(%weights, %ky + 2)
        %kx = -2
        loop while %kx <= 2 {
          %sx_i = @clamp_int(%x + %kx, 0, %out_width - 1)
          %acc = %acc + list.get(%resized, %sy_i * %out_width + %sx_i) * %wy * list.get(%weights, %kx + 2)
          %kx = %kx + 1
        }
        %ky = %ky + 1
      }
      %blurred = list.set(%blurred, %y * %out_width + %x, %acc / 256.0)
      %x = %x + 1
    }
    %y = %y + 1
  }

  %edges = list.fill(%out_count, 0.0)
  %min_v = 1e308
  %max_v = -1e308
  %y = 0
  loop while %y < %out_height {
    %ym1 = @clamp_int(%y - 1, 0, %out_height - 1) * %out_width
    %y0 = %y * %out_width
    %yp1 = @clamp_int(%y + 1, 0, %out_height - 1) * %out_width
    %x = 0
    loop while %x < %out_width {
      %xm1 = @clamp_int(%x - 1, 0, %out_width - 1)
      %xp1 = @clamp_int(%x + 1, 0, %out_width - 1)
      %gx = 0.0 - list.get(%blurred, %ym1 + %xm1) + list.get(%blurred, %ym1 + %xp1)
        - 2.0 * list.get(%blurred, %y0 + %xm1) + 2.0 * list.get(%blurred, %y0 + %xp1)
        - list.get(%blurred, %yp1 + %xm1) + list.get(%blurred, %yp1 + %xp1)
      %gy = 0.0 - list.get(%blurred, %ym1 + %xm1) - 2.0 * list.get(%blurred, %ym1 + %x) - list.get(%blurred, %ym1 + %xp1)
        + list.get(%blurred, %yp1 + %xm1) + 2.0 * list.get(%blurred, %yp1 + %x) + list.get(%blurred, %yp1 + %xp1)
      %mag = math.sqrt(%gx * %gx + %gy * %gy)
      %edges = list.set(%edges, %y0 + %x, %mag)
      if %mag < %min_v { %min_v = %mag }
      if %mag > %max_v { %max_v = %mag }
      %x = %x + 1
    }
    %y = %y + 1
  }

  %pgm_header = text.to_bytes(text.format("P5\n{} {}\n255\n", %out_width, %out_height))
  %pixels = bytes.empty()
  %span = %max_v - %min_v
  %min_byte = 255
  %max_byte = 0
  %sum = 0
  %idx = 0
  loop while %idx < %out_count {
    %val = if %span < 1e-12 {
      0
    } else {
      @clamp_int(math.floor_int((list.get(%edges, %idx) - %min_v) * 255.0 / %span + 0.5), 0, 255)
    }
    %pixels = bytes.push(%pixels, %val)
    if %val < %min_byte { %min_byte = %val }
    if %val > %max_byte { %max_byte = %val }
    %sum = %sum + %val
    %idx = %idx + 1
  }

  return @ProcessedImage {
    pgm_bytes: bytes.concat(%pgm_header, %pixels),
    width: %out_width,
    height: %out_height,
    minimum_byte: %min_byte,
    maximum_byte: %max_byte,
    mean: float64.from_int(%sum) / float64.from_int(%out_count),
    sum: %sum
  }
}
