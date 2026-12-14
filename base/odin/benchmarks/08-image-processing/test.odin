package main

import "core:fmt"
import "core:math"
import "core:os"
import "core:strconv"

Processed_Image :: struct {
	width:    int,
	height:   int,
	pixels:   []u8,
	min_byte: u8,
	max_byte: u8,
	mean:     f64,
	sum:      u64,
}

clamp_int :: proc(v, lo, hi: int) -> int {
	if v < lo {
		return lo
	}
	if v > hi {
		return hi
	}
	return v
}

parse_p6_header :: proc(buf: []u8) -> (width: int, height: int, data_offset: int, ok: bool) {
	i := 0
	tokens: [4]string
	tok_count := 0

	for tok_count < 4 && i < len(buf) {
		for i < len(buf) && (buf[i] == ' ' || buf[i] == '\t' || buf[i] == '\n' || buf[i] == '\r') {
			i += 1
		}
		if i < len(buf) && buf[i] == '#' {
			for i < len(buf) && buf[i] != '\n' {
				i += 1
			}
			continue
		}
		start := i
		for i < len(buf) && buf[i] != ' ' && buf[i] != '\t' && buf[i] != '\n' && buf[i] != '\r' && buf[i] != '#' {
			i += 1
		}
		if i > start {
			tokens[tok_count] = string(buf[start:i])
			tok_count += 1
		}
	}

	if tok_count < 4 || tokens[0] != "P6" {
		return 0, 0, 0, false
	}
	w, w_ok := strconv.parse_int(tokens[1])
	h, h_ok := strconv.parse_int(tokens[2])
	max_val, m_ok := strconv.parse_int(tokens[3])
	if !w_ok || !h_ok || !m_ok || max_val != 255 {
		return 0, 0, 0, false
	}
	return w, h, i + 1, true
}

process_image :: proc(raw: []u8, out_w: int, out_h: int) -> (Processed_Image, bool) {
	in_w, in_h, data_offset, hdr_ok := parse_p6_header(raw)
	if !hdr_ok {
		return Processed_Image{}, false
	}
	in_count := in_w * in_h
	if len(raw) < data_offset + in_count * 3 {
		return Processed_Image{}, false
	}

	gray := make([]f64, in_count)
	defer delete(gray)
	for i := 0; i < in_count; i += 1 {
		p := data_offset + i * 3
		gray[i] = 0.299 * f64(raw[p]) + 0.587 * f64(raw[p + 1]) + 0.114 * f64(raw[p + 2])
	}

	out_count := out_w * out_h
	resized := make([]f64, out_count)
	defer delete(resized)

	for dy := 0; dy < out_h; dy += 1 {
		sy: f64 = 0.0
		if out_h > 1 {
			sy = f64(dy) * f64(in_h - 1) / f64(out_h - 1)
		}
		y0 := int(math.floor(sy))
		y1 := min(y0 + 1, in_h - 1)
		fy := sy - f64(y0)
		for dx := 0; dx < out_w; dx += 1 {
			sx: f64 = 0.0
			if out_w > 1 {
				sx = f64(dx) * f64(in_w - 1) / f64(out_w - 1)
			}
			x0 := int(math.floor(sx))
			x1 := min(x0 + 1, in_w - 1)
			fx := sx - f64(x0)
			v00 := gray[y0 * in_w + x0]
			v10 := gray[y0 * in_w + x1]
			v01 := gray[y1 * in_w + x0]
			v11 := gray[y1 * in_w + x1]
			resized[dy * out_w + dx] = (1.0 - fx) * (1.0 - fy) * v00 +
				fx * (1.0 - fy) * v10 +
				(1.0 - fx) * fy * v01 +
				fx * fy * v11
		}
	}

	weights := [5]f64{1.0, 4.0, 6.0, 4.0, 1.0}
	blurred := make([]f64, out_count)
	defer delete(blurred)
	max_x := out_w - 1
	max_y := out_h - 1

	for y := 0; y < out_h; y += 1 {
		for x := 0; x < out_w; x += 1 {
			acc: f64 = 0.0
			for ky := -2; ky <= 2; ky += 1 {
				sy := clamp_int(y + ky, 0, max_y)
				wy := weights[ky + 2]
				row := sy * out_w
				for kx := -2; kx <= 2; kx += 1 {
					sx := clamp_int(x + kx, 0, max_x)
					acc += resized[row + sx] * wy * weights[kx + 2]
				}
			}
			blurred[y * out_w + x] = acc / 256.0
		}
	}

	edges := make([]f64, out_count)
	defer delete(edges)
	min_v := math.inf_f64(1)
	max_v := math.inf_f64(-1)

	for y := 0; y < out_h; y += 1 {
		ym1 := clamp_int(y - 1, 0, max_y) * out_w
		y0 := y * out_w
		yp1 := clamp_int(y + 1, 0, max_y) * out_w
		for x := 0; x < out_w; x += 1 {
			xm1 := clamp_int(x - 1, 0, max_x)
			xp1 := clamp_int(x + 1, 0, max_x)
			gx := -blurred[ym1 + xm1] + blurred[ym1 + xp1] -
				2.0 * blurred[y0 + xm1] + 2.0 * blurred[y0 + xp1] -
				blurred[yp1 + xm1] + blurred[yp1 + xp1]
			gy := -blurred[ym1 + xm1] - 2.0 * blurred[ym1 + x] - blurred[ym1 + xp1] +
				blurred[yp1 + xm1] + 2.0 * blurred[yp1 + x] + blurred[yp1 + xp1]
			mag := math.hypot(gx, gy)
			edges[y * out_w + x] = mag
			if mag < min_v {
				min_v = mag
			}
			if mag > max_v {
				max_v = mag
			}
		}
	}

	pixels := make([]u8, out_count)
	span := max_v - min_v
	min_byte: u8 = 255
	max_byte: u8 = 0
	sum: u64 = 0

	for i := 0; i < out_count; i += 1 {
		val: u8 = 0
		if span >= 1e-12 {
			scaled := math.floor((edges[i] - min_v) * 255.0 / span + 0.5)
			if scaled < 0.0 {
				val = 0
			} else if scaled > 255.0 {
				val = 255
			} else {
				val = u8(scaled)
			}
		}
		pixels[i] = val
		if val < min_byte {
			min_byte = val
		}
		if val > max_byte {
			max_byte = val
		}
		sum += u64(val)
	}

	mean := f64(sum) / f64(out_count)
	return Processed_Image{
		width    = out_w,
		height   = out_h,
		pixels   = pixels,
		min_byte = min_byte,
		max_byte = max_byte,
		mean     = mean,
		sum      = sum,
	}, true
}

main :: proc() {
	if len(os.args) < 5 {
		fmt.eprintln("Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]")
		os.exit(1)
	}

	input_path := os.args[1]
	output_path := os.args[2]
	out_w, w_ok := strconv.parse_int(os.args[3])
	out_h, h_ok := strconv.parse_int(os.args[4])
	if !w_ok || !h_ok || out_w <= 0 || out_h <= 0 {
		fmt.eprintln("Invalid output dimensions")
		os.exit(1)
	}

	raw, read_err := os.read_entire_file(input_path, context.allocator)
	if read_err != nil {
		fmt.eprintf("Failed to read %s\n", input_path)
		os.exit(1)
	}
	defer delete(raw)

	image, ok := process_image(raw, out_w, out_h)
	if !ok {
		fmt.eprintln("Invalid P6 PPM input")
		os.exit(1)
	}
	defer delete(image.pixels)

	header := fmt.aprintf("P5\n%d %d\n255\n", image.width, image.height)
	defer delete(header)
	out_buf := make([]u8, len(header) + len(image.pixels))
	defer delete(out_buf)
	copy(out_buf[:len(header)], transmute([]u8)header)
	copy(out_buf[len(header):], image.pixels)

	if write_err := os.write_entire_file(output_path, out_buf); write_err != nil {
		fmt.eprintf("Failed to write %s\n", output_path)
		os.exit(1)
	}

	fmt.printf("dimensions %dx%d min %d max %d mean %.4f sum %d\n", image.width, image.height, image.min_byte, image.max_byte, image.mean, image.sum)
}
