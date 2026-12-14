# 08-image-processing in QuantoScript (1-based indexing)

func clamp_index(value, lower, upper) {
    if value < lower {
        return lower
    } maybe value > upper {
        return upper
    }
    return value
}

func format_fixed4(value) {
    scaled = floor(value * 10000.0 + 0.5)
    whole = floor(scaled / 10000)
    fraction = scaled - whole * 10000
    fraction_text = str(int(fraction))
    while len(fraction_text) < 4 {
        fraction_text = "0" + fraction_text
    }
    return str(int(whole)) + "." + fraction_text
}

func parse_p6_header(raw) {
    tokens = []
    index = 1
    length = len(raw)

    while len(tokens) < 4 && index <= length {
        while index <= length {
            code = raw[index]
            if code != 32 && code != 9 && code != 10 && code != 13 {
                break
            }
            index = index + 1
        }
        if index <= length && raw[index] == 35 {
            while index <= length && raw[index] != 10 {
                index = index + 1
            }
            continue
        }
        word = ""
        while index <= length {
            code = raw[index]
            if code == 32 || code == 9 || code == 10 || code == 13 || code == 35 {
                break
            }
            word = word + chr(code)
            index = index + 1
        }
        if len(word) > 0 {
            tokens.append(word)
        }
    }

    return {
        "width": int(tokens[2]),
        "height": int(tokens[3]),
        "data_offset": index + 1
    }
}

func process_image(raw, output_width, output_height) {
    header = parse_p6_header(raw)
    input_width = header["width"]
    input_height = header["height"]
    offset = header["data_offset"]
    input_pixels = input_width * input_height

    grayscale = []
    pixel = 0
    while pixel < input_pixels {
        base = offset + pixel * 3
        red = float(raw[base])
        green = float(raw[base + 1])
        blue = float(raw[base + 2])
        grayscale.append(0.299 * red + 0.587 * green + 0.114 * blue)
        pixel = pixel + 1
    }

    output_pixels = output_width * output_height
    resized = []
    dy = 0
    while dy < output_height {
        sy = 0.0
        if output_height > 1 {
            sy = float(dy) * float(input_height - 1) / float(output_height - 1)
        }
        y0 = int(floor(sy))
        y1 = clamp_index(y0 + 1, 0, input_height - 1)
        fy = sy - float(y0)

        dx = 0
        while dx < output_width {
            sx = 0.0
            if output_width > 1 {
                sx = float(dx) * float(input_width - 1) / float(output_width - 1)
            }
            x0 = int(floor(sx))
            x1 = clamp_index(x0 + 1, 0, input_width - 1)
            fx = sx - float(x0)

            top = grayscale[y0 * input_width + x0 + 1] * (1.0 - fx) + grayscale[y0 * input_width + x1 + 1] * fx
            bottom = grayscale[y1 * input_width + x0 + 1] * (1.0 - fx) + grayscale[y1 * input_width + x1 + 1] * fx
            resized.append(top * (1.0 - fy) + bottom * fy)
            dx = dx + 1
        }
        dy = dy + 1
    }

    weights = [1.0, 4.0, 6.0, 4.0, 1.0]
    blurred = []
    y = 0
    while y < output_height {
        x = 0
        while x < output_width {
            sum = 0.0
            ky = -2
            while ky <= 2 {
                sample_y = clamp_index(y + ky, 0, output_height - 1)
                wy = weights[ky + 3]
                kx = -2
                while kx <= 2 {
                    sample_x = clamp_index(x + kx, 0, output_width - 1)
                    sum = sum + resized[sample_y * output_width + sample_x + 1] * wy * weights[kx + 3]
                    kx = kx + 1
                }
                ky = ky + 1
            }
            blurred.append(sum / 256.0)
            x = x + 1
        }
        y = y + 1
    }

    magnitudes = []
    minimum_mag = 1.0e300
    maximum_mag = -1.0e300
    y = 0
    while y < output_height {
        ym1 = clamp_index(y - 1, 0, output_height - 1)
        yp1 = clamp_index(y + 1, 0, output_height - 1)
        x = 0
        while x < output_width {
            xm1 = clamp_index(x - 1, 0, output_width - 1)
            xp1 = clamp_index(x + 1, 0, output_width - 1)

            tl = blurred[ym1 * output_width + xm1 + 1]
            tc = blurred[ym1 * output_width + x + 1]
            tr = blurred[ym1 * output_width + xp1 + 1]
            ml = blurred[y * output_width + xm1 + 1]
            mr = blurred[y * output_width + xp1 + 1]
            bl = blurred[yp1 * output_width + xm1 + 1]
            bc = blurred[yp1 * output_width + x + 1]
            br = blurred[yp1 * output_width + xp1 + 1]

            gx = -tl + tr - 2.0 * ml + 2.0 * mr - bl + br
            gy = -tl - 2.0 * tc - tr + bl + 2.0 * bc + br
            magnitude = sqrt(gx * gx + gy * gy)
            magnitudes.append(magnitude)
            if magnitude < minimum_mag {
                minimum_mag = magnitude
            }
            if magnitude > maximum_mag {
                maximum_mag = magnitude
            }
            x = x + 1
        }
        y = y + 1
    }

    header_text = "P5\n" + str(output_width) + " " + str(output_height) + "\n255\n"
    pgm_bytes = []
    h = 1
    while h <= len(header_text) {
        pgm_bytes.append(ord(header_text[h]))
        h = h + 1
    }

    span = maximum_mag - minimum_mag
    minimum_byte = 255
    maximum_byte = 0
    pixel_sum = 0
    index = 1
    while index <= output_pixels {
        value = 0
        if span >= 1.0e-12 {
            scaled = int(floor((magnitudes[index] - minimum_mag) * 255.0 / span + 0.5))
            value = clamp_index(scaled, 0, 255)
        }
        pgm_bytes.append(value)
        if value < minimum_byte {
            minimum_byte = value
        }
        if value > maximum_byte {
            maximum_byte = value
        }
        pixel_sum = pixel_sum + value
        index = index + 1
    }

    mean = 0.0
    if output_pixels > 0 {
        mean = float(pixel_sum) / float(output_pixels)
    }

    return {
        "pgm_bytes": pgm_bytes,
        "min": minimum_byte,
        "max": maximum_byte,
        "mean": mean,
        "sum": pixel_sum
    }
}
