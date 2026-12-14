module main

import math
import os

struct ImageResult {
	header   string
	pixels   []u8
	width    int
	height   int
	min_byte u8
	max_byte u8
	mean     f64
	sum      u64
}

fn clamp_int(v int, lo int, hi int) int {
	if v < lo {
		return lo
	}
	if v > hi {
		return hi
	}
	return v
}

fn parse_p6_header(buf []u8) !(int, int, int) {
	mut i := 0
	len := buf.len
	mut tokens := []string{cap: 4}

	for tokens.len < 4 && i < len {
		for i < len && (buf[i] == ` ` || buf[i] == `\t` || buf[i] == `\n` || buf[i] == `\r`) {
			i++
		}
		if i < len && buf[i] == `#` {
			for i < len && buf[i] != `\n` {
				i++
			}
			continue
		}
		start := i
		for i < len && buf[i] != ` ` && buf[i] != `\t` && buf[i] != `\n` && buf[i] != `\r` && buf[i] != `#` {
			i++
		}
		if i > start {
			tokens << buf[start..i].bytestr()
		}
	}

	if tokens.len < 4 || tokens[0] != 'P6' || tokens[3].int() != 255 {
		return error('Invalid P6 PPM header')
	}

	return tokens[1].int(), tokens[2].int(), i + 1
}

struct StageTask {
	in_w    int
	in_h    int
	out_w   int
	out_h   int
	y_start int
	y_end   int
mut:
	src       []f64
	dst_ptr   &f64 = unsafe { nil }
	local_min f64
	local_max f64
}

fn resize_worker(mut t StageTask) {
	for dy in t.y_start .. t.y_end {
		sy := if t.out_h > 1 { f64(dy) * f64(t.in_h - 1) / f64(t.out_h - 1) } else { 0.0 }
		y0 := int(math.floor(sy))
		y1 := if y0 + 1 < t.in_h { y0 + 1 } else { t.in_h - 1 }
		fy := sy - f64(y0)
		dst_row := dy * t.out_w
		for dx in 0 .. t.out_w {
			sx := if t.out_w > 1 { f64(dx) * f64(t.in_w - 1) / f64(t.out_w - 1) } else { 0.0 }
			x0 := int(math.floor(sx))
			x1 := if x0 + 1 < t.in_w { x0 + 1 } else { t.in_w - 1 }
			fx := sx - f64(x0)
			v00 := t.src[y0 * t.in_w + x0]
			v10 := t.src[y0 * t.in_w + x1]
			v01 := t.src[y1 * t.in_w + x0]
			v11 := t.src[y1 * t.in_w + x1]
			val := (1.0 - fx) * (1.0 - fy) * v00 + fx * (1.0 - fy) * v10 + (1.0 - fx) * fy * v01 + fx * fy * v11
			unsafe {
				t.dst_ptr[dst_row + dx] = val
			}
		}
	}
}

fn blur_worker(mut t StageTask) {
	weights := [1.0, 4.0, 6.0, 4.0, 1.0]
	max_x := t.out_w - 1
	max_y := t.out_h - 1

	for y in t.y_start .. t.y_end {
		dst_row := y * t.out_w
		for x in 0 .. t.out_w {
			mut acc := 0.0
			for ky in -2 .. 3 {
				sy := clamp_int(y + ky, 0, max_y)
				wy := weights[ky + 2]
				src_row := sy * t.out_w
				for kx in -2 .. 3 {
					sx := clamp_int(x + kx, 0, max_x)
					acc += t.src[src_row + sx] * wy * weights[kx + 2]
				}
			}
			unsafe {
				t.dst_ptr[dst_row + x] = acc / 256.0
			}
		}
	}
}

fn sobel_worker(mut t StageTask) {
	max_x := t.out_w - 1
	max_y := t.out_h - 1
	mut local_min := math.inf(1)
	mut local_max := math.inf(-1)

	for y in t.y_start .. t.y_end {
		ym1 := clamp_int(y - 1, 0, max_y) * t.out_w
		y0 := y * t.out_w
		yp1 := clamp_int(y + 1, 0, max_y) * t.out_w
		for x in 0 .. t.out_w {
			xm1 := clamp_int(x - 1, 0, max_x)
			xp1 := clamp_int(x + 1, 0, max_x)
			gx := -t.src[ym1 + xm1] + t.src[ym1 + xp1] - 2.0 * t.src[y0 + xm1] + 2.0 * t.src[y0 + xp1] - t.src[yp1 + xm1] + t.src[yp1 + xp1]
			gy := -t.src[ym1 + xm1] - 2.0 * t.src[ym1 + x] - t.src[ym1 + xp1] + t.src[yp1 + xm1] + 2.0 * t.src[yp1 + x] + t.src[yp1 + xp1]
			mag := math.sqrt(gx * gx + gy * gy)
			unsafe {
				t.dst_ptr[y0 + x] = mag
			}
			if mag < local_min {
				local_min = mag
			}
			if mag > local_max {
				local_max = mag
			}
		}
	}
	t.local_min = local_min
	t.local_max = local_max
}

fn process_image(raw []u8, out_w int, out_h int, workers int) !ImageResult {
	in_w, in_h, offset := parse_p6_header(raw)!
	in_count := in_w * in_h
	if raw.len < offset + in_count * 3 {
		return error('Truncated P6 pixel payload')
	}

	mut gray := []f64{len: in_count}
	for i in 0 .. in_count {
		p := offset + i * 3
		gray[i] = 0.299 * f64(raw[p]) + 0.587 * f64(raw[p + 1]) + 0.114 * f64(raw[p + 2])
	}

	out_count := out_w * out_h
	mut resized := []f64{len: out_count}
	mut blurred := []f64{len: out_count}
	mut edges := []f64{len: out_count}
	mut pixels := []u8{len: out_count}

	mut thread_count := if workers < out_h { workers } else { out_h }
	if thread_count < 1 {
		thread_count = 1
	}

	rows_per_chunk := (out_h + thread_count - 1) / thread_count
	mut tasks := []&StageTask{cap: thread_count}
	for i in 0 .. thread_count {
		y_start := i * rows_per_chunk
		if y_start >= out_h {
			break
		}
		mut y_end := y_start + rows_per_chunk
		if y_end > out_h {
			y_end = out_h
		}
		tasks << &StageTask{
			in_w: in_w
			in_h: in_h
			out_w: out_w
			out_h: out_h
			y_start: y_start
			y_end: y_end
		}
	}

	for i in 0 .. tasks.len {
		mut task := tasks[i]
		task.src = gray
		task.dst_ptr = unsafe { &f64(resized.data) }
	}
	if tasks.len <= 1 {
		mut t0 := tasks[0]
		resize_worker(mut t0)
	} else {
		mut threads := []thread{cap: tasks.len}
		for i in 0 .. tasks.len {
			mut task := tasks[i]
			threads << spawn resize_worker(mut task)
		}
		threads.wait()
	}

	for i in 0 .. tasks.len {
		mut task := tasks[i]
		task.src = resized
		task.dst_ptr = unsafe { &f64(blurred.data) }
	}
	if tasks.len <= 1 {
		mut t0 := tasks[0]
		blur_worker(mut t0)
	} else {
		mut threads := []thread{cap: tasks.len}
		for i in 0 .. tasks.len {
			mut task := tasks[i]
			threads << spawn blur_worker(mut task)
		}
		threads.wait()
	}

	for i in 0 .. tasks.len {
		mut task := tasks[i]
		task.src = blurred
		task.dst_ptr = unsafe { &f64(edges.data) }
		task.local_min = math.inf(1)
		task.local_max = math.inf(-1)
	}
	if tasks.len <= 1 {
		mut t0 := tasks[0]
		sobel_worker(mut t0)
	} else {
		mut threads := []thread{cap: tasks.len}
		for i in 0 .. tasks.len {
			mut task := tasks[i]
			threads << spawn sobel_worker(mut task)
		}
		threads.wait()
	}

	mut min_v := math.inf(1)
	mut max_v := math.inf(-1)
	for task in tasks {
		if task.local_min < min_v {
			min_v = task.local_min
		}
		if task.local_max > max_v {
			max_v = task.local_max
		}
	}

	span := max_v - min_v
	mut min_byte := u8(255)
	mut max_byte := u8(0)
	mut sum := u64(0)

	for i in 0 .. out_count {
		mut val := u8(0)
		if span >= 1e-12 {
			scaled := math.floor(((edges[i] - min_v) * 255.0) / span + 0.5)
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

	header := 'P5\n${out_w} ${out_h}\n255\n'
	mean := f64(sum) / f64(out_count)
	return ImageResult{
		header: header
		pixels: pixels
		width: out_w
		height: out_h
		min_byte: min_byte
		max_byte: max_byte
		mean: mean
		sum: sum
	}
}

fn main() {
	if os.args.len < 5 {
		eprintln('Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]')
		exit(1)
	}

	input_path := os.args[1]
	output_path := os.args[2]
	out_w := os.args[3].int()
	out_h := os.args[4].int()
	mut workers := 1
	if os.args.len > 5 {
		w := os.args[5].int()
		workers = if w > 1 { w } else { 1 }
	}
	if out_w <= 0 || out_h <= 0 {
		eprintln('Invalid output dimensions')
		exit(1)
	}

	raw := os.read_bytes(input_path) or {
		eprintln('Failed to open ${input_path}')
		exit(1)
	}

	res := process_image(raw, out_w, out_h, workers) or {
		eprintln(err.msg())
		exit(1)
	}

	mut out_file := os.create(output_path) or {
		eprintln('Failed to open ${output_path} for writing')
		exit(1)
	}
	out_file.write_string(res.header) or {
		out_file.close()
		exit(1)
	}
	out_file.write(res.pixels) or {
		out_file.close()
		exit(1)
	}
	out_file.close()

	println('dimensions ${res.width}x${res.height} min ${res.min_byte} max ${res.max_byte} mean ${res.mean:.4f} sum ${res.sum}')
}
