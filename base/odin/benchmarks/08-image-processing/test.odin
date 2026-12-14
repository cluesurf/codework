package main

import "core:fmt"
import "core:math"
import "core:os"
import "core:strconv"
import "core:thread"

Processed_Image :: struct {
	width:    int,
	height:   int,
	pixels:   []u8,
	min_byte: u8,
	max_byte: u8,
	mean:     f64,
	sum:      u64,
}

Resize_Stripe :: struct {
	gray:    []f64,
	resized: []f64,
	in_w:    int,
	in_h:    int,
	out_w:   int,
	out_h:   int,
	y_start: int,
	y_end:   int,
}

Blur_Stripe :: struct {
	resized: []f64,
	blurred: []f64,
	out_w:   int,
	out_h:   int,
	y_start: int,
	y_end:   int,
}

Sobel_Stripe :: struct {
	blurred: []f64,
	edges:   []f64,
	out_w:   int,
	out_h:   int,
	y_start: int,
	y_end:   int,
	min_v:   f64,
	max_v:   f64,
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
	if !w_ok || !h_ok || !m_ok || w <= 0 || h <= 0 || max_val != 255 {
		return 0, 0, 0, false
	}
	return w, h, i + 1, true
}

resize_range :: proc(s: ^Resize_Stripe) {
	for dy := s.y_start; dy < s.y_end; dy += 1 {
		sy: f64 = 0.0
		if s.out_h > 1 {
			sy = f64(dy) * f64(s.in_h - 1) / f64(s.out_h - 1)
		}
		y0 := int(math.floor(sy))
		y1 := min(y0 + 1, s.in_h - 1)
		fy := sy - f64(y0)
		for dx := 0; dx < s.out_w; dx += 1 {
			sx: f64 = 0.0
			if s.out_w > 1 {
				sx = f64(dx) * f64(s.in_w - 1) / f64(s.out_w - 1)
			}
			x0 := int(math.floor(sx))
			x1 := min(x0 + 1, s.in_w - 1)
			fx := sx - f64(x0)
			v00 := s.gray[y0 * s.in_w + x0]
			v10 := s.gray[y0 * s.in_w + x1]
			v01 := s.gray[y1 * s.in_w + x0]
			v11 := s.gray[y1 * s.in_w + x1]
			s.resized[dy * s.out_w + dx] = (1.0 - fx) * (1.0 - fy) * v00 +
				fx * (1.0 - fy) * v10 +
				(1.0 - fx) * fy * v01 +
				fx * fy * v11
		}
	}
}

resize_worker :: proc(t: ^thread.Thread) {
	resize_range(cast(^Resize_Stripe)t.data)
}

blur_range :: proc(s: ^Blur_Stripe) {
	weights := [5]f64{1.0, 4.0, 6.0, 4.0, 1.0}
	max_x := s.out_w - 1
	max_y := s.out_h - 1
	for y := s.y_start; y < s.y_end; y += 1 {
		for x := 0; x < s.out_w; x += 1 {
			acc: f64 = 0.0
			for ky := -2; ky <= 2; ky += 1 {
				sy := clamp_int(y + ky, 0, max_y)
				wy := weights[ky + 2]
				row := sy * s.out_w
				for kx := -2; kx <= 2; kx += 1 {
					sx := clamp_int(x + kx, 0, max_x)
					acc += s.resized[row + sx] * wy * weights[kx + 2]
				}
			}
			s.blurred[y * s.out_w + x] = acc / 256.0
		}
	}
}

blur_worker :: proc(t: ^thread.Thread) {
	blur_range(cast(^Blur_Stripe)t.data)
}

sobel_range :: proc(s: ^Sobel_Stripe) {
	max_x := s.out_w - 1
	max_y := s.out_h - 1
	local_min := math.inf_f64(1)
	local_max := math.inf_f64(-1)
	for y := s.y_start; y < s.y_end; y += 1 {
		ym1 := clamp_int(y - 1, 0, max_y) * s.out_w
		y0 := y * s.out_w
		yp1 := clamp_int(y + 1, 0, max_y) * s.out_w
		for x := 0; x < s.out_w; x += 1 {
			xm1 := clamp_int(x - 1, 0, max_x)
			xp1 := clamp_int(x + 1, 0, max_x)
			gx := -s.blurred[ym1 + xm1] + s.blurred[ym1 + xp1] -
				2.0 * s.blurred[y0 + xm1] + 2.0 * s.blurred[y0 + xp1] -
				s.blurred[yp1 + xm1] + s.blurred[yp1 + xp1]
			gy := -s.blurred[ym1 + xm1] - 2.0 * s.blurred[ym1 + x] - s.blurred[ym1 + xp1] +
				s.blurred[yp1 + xm1] + 2.0 * s.blurred[yp1 + x] + s.blurred[yp1 + xp1]
			mag := math.hypot(gx, gy)
			s.edges[y * s.out_w + x] = mag
			if mag < local_min {
				local_min = mag
			}
			if mag > local_max {
				local_max = mag
			}
		}
	}
	s.min_v = local_min
	s.max_v = local_max
}

sobel_worker :: proc(t: ^thread.Thread) {
	sobel_range(cast(^Sobel_Stripe)t.data)
}

process_image :: proc(raw: []u8, out_w: int, out_h: int, workers: int = 1) -> (Processed_Image, bool) {
	if out_w <= 0 || out_h <= 0 {
		return Processed_Image{}, false
	}
	in_w, in_h, data_offset, hdr_ok := parse_p6_header(raw)
	if !hdr_ok {
		return Processed_Image{}, false
	}
	in_count := in_w * in_h
	if data_offset > len(raw) || len(raw) - data_offset < in_count * 3 {
		return Processed_Image{}, false
	}

	gray := make([]f64, in_count)
	defer delete(gray)
	for i := 0; i < in_count; i += 1 {
		p := data_offset + i * 3
		gray[i] = 0.299 * f64(raw[p]) + 0.587 * f64(raw[p + 1]) + 0.114 * f64(raw[p + 2])
	}

	out_count := out_w * out_h
	thread_count := min(max(1, workers), out_h)
	rows_per_worker := (out_h + thread_count - 1) / thread_count

	resized := make([]f64, out_count)
	defer delete(resized)

	if thread_count <= 1 {
		stripe := Resize_Stripe{
			gray    = gray,
			resized = resized,
			in_w    = in_w,
			in_h    = in_h,
			out_w   = out_w,
			out_h   = out_h,
			y_start = 0,
			y_end   = out_h,
		}
		resize_range(&stripe)
	} else {
		stripes := make([]Resize_Stripe, thread_count)
		defer delete(stripes)
		threads := make([dynamic]^thread.Thread, 0, thread_count)
		defer delete(threads)
		for i := 0; i < thread_count; i += 1 {
			y_start := i * rows_per_worker
			if y_start >= out_h {
				break
			}
			y_end := min(out_h, y_start + rows_per_worker)
			stripes[i] = Resize_Stripe{
				gray    = gray,
				resized = resized,
				in_w    = in_w,
				in_h    = in_h,
				out_w   = out_w,
				out_h   = out_h,
				y_start = y_start,
				y_end   = y_end,
			}
			t := thread.create(resize_worker)
			t.data = &stripes[i]
			append(&threads, t)
			thread.start(t)
		}
		for t in threads {
			thread.join(t)
			thread.destroy(t)
		}
	}

	blurred := make([]f64, out_count)
	defer delete(blurred)

	if thread_count <= 1 {
		stripe := Blur_Stripe{
			resized = resized,
			blurred = blurred,
			out_w   = out_w,
			out_h   = out_h,
			y_start = 0,
			y_end   = out_h,
		}
		blur_range(&stripe)
	} else {
		stripes := make([]Blur_Stripe, thread_count)
		defer delete(stripes)
		threads := make([dynamic]^thread.Thread, 0, thread_count)
		defer delete(threads)
		for i := 0; i < thread_count; i += 1 {
			y_start := i * rows_per_worker
			if y_start >= out_h {
				break
			}
			y_end := min(out_h, y_start + rows_per_worker)
			stripes[i] = Blur_Stripe{
				resized = resized,
				blurred = blurred,
				out_w   = out_w,
				out_h   = out_h,
				y_start = y_start,
				y_end   = y_end,
			}
			t := thread.create(blur_worker)
			t.data = &stripes[i]
			append(&threads, t)
			thread.start(t)
		}
		for t in threads {
			thread.join(t)
			thread.destroy(t)
		}
	}

	edges := make([]f64, out_count)
	defer delete(edges)
	min_v := math.inf_f64(1)
	max_v := math.inf_f64(-1)

	if thread_count <= 1 {
		stripe := Sobel_Stripe{
			blurred = blurred,
			edges   = edges,
			out_w   = out_w,
			out_h   = out_h,
			y_start = 0,
			y_end   = out_h,
		}
		sobel_range(&stripe)
		min_v = stripe.min_v
		max_v = stripe.max_v
	} else {
		stripes := make([]Sobel_Stripe, thread_count)
		defer delete(stripes)
		threads := make([dynamic]^thread.Thread, 0, thread_count)
		defer delete(threads)
		for i := 0; i < thread_count; i += 1 {
			y_start := i * rows_per_worker
			if y_start >= out_h {
				break
			}
			y_end := min(out_h, y_start + rows_per_worker)
			stripes[i] = Sobel_Stripe{
				blurred = blurred,
				edges   = edges,
				out_w   = out_w,
				out_h   = out_h,
				y_start = y_start,
				y_end   = y_end,
			}
			t := thread.create(sobel_worker)
			t.data = &stripes[i]
			append(&threads, t)
			thread.start(t)
		}
		for t in threads {
			thread.join(t)
			thread.destroy(t)
		}
		for i := 0; i < len(threads); i += 1 {
			if stripes[i].min_v < min_v {
				min_v = stripes[i].min_v
			}
			if stripes[i].max_v > max_v {
				max_v = stripes[i].max_v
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
	workers := 1
	if len(os.args) > 5 {
		if parsed, ok := strconv.parse_int(os.args[5]); ok && parsed > 1 {
			workers = parsed
		}
	}

	raw, read_err := os.read_entire_file(input_path, context.allocator)
	if read_err != nil {
		fmt.eprintf("Failed to read %s\n", input_path)
		os.exit(1)
	}
	defer delete(raw)

	image, ok := process_image(raw, out_w, out_h, workers)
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
