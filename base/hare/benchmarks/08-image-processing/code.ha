use fmt;
use math;
use os;
use strconv;
use strings;

fn clamp_coord(v: i64, hi: size) size = {
	if (v < 0) {
		return 0;
	};
	const u = v: size;
	return if (u > hi) hi else u;
};

fn is_pnm_space(b: u8) bool = {
	return b == 0x20u8 || b == 0x09u8 || b == 0x0Au8 || b == 0x0Du8;
};

export fn parse_p6_header(buf: []u8) (size, size, size) = {
	let idx = 0z;
	let tokens: [4]str = ["", "", "", ""];
	let tok_count = 0z;

	for (tok_count < 4 && idx < len(buf)) {
		for (idx < len(buf) && is_pnm_space(buf[idx])) {
			idx += 1;
		};
		if (idx < len(buf) && buf[idx] == 0x23u8) {
			for (idx < len(buf) && buf[idx] != 0x0Au8) {
				idx += 1;
			};
			continue;
		};
		const start = idx;
		for (idx < len(buf) && !is_pnm_space(buf[idx]) && buf[idx] != 0x23u8) {
			idx += 1;
		};
		if (idx > start) {
			tokens[tok_count] = strings::fromutf8(buf[start..idx])!;
			tok_count += 1;
		};
	};

	if (tok_count < 4 || tokens[0] != "P6") {
		fmt::errorln("Invalid P6 PPM header")!;
		os::exit(1);
	};
	const w = strconv::stoz(tokens[1])!;
	const h = strconv::stoz(tokens[2])!;
	const max_val = strconv::stoz(tokens[3])!;
	if (w == 0 || h == 0 || max_val != 255 || idx + 1 > len(buf)) {
		fmt::errorln("Invalid P6 PPM header")!;
		os::exit(1);
	};
	return (w, h, idx + 1);
};

export type image_stats = struct {
	min_byte: u8,
	max_byte: u8,
	mean: f64,
	sum: u64,
};

export fn process_image(gray: []f64, in_w: size, in_h: size, out_w: size, out_h: size, pixels: []u8) image_stats = {
	const out_count = out_w * out_h;
	let resized: []f64 = alloc([0.0...], out_count)!;
	let blurred: []f64 = alloc([0.0...], out_count)!;
	let edges: []f64 = alloc([0.0...], out_count)!;
	defer free(resized);
	defer free(blurred);
	defer free(edges);

	for (let dy = 0z; dy < out_h; dy += 1) {
		const sy = if (out_h > 1)
			((dy * (in_h - 1)): f64) / ((out_h - 1): f64)
		else
			0.0;
		const y0 = math::floorf64(sy): size;
		const y1 = if (y0 + 1 < in_h) y0 + 1 else in_h - 1;
		const fy = sy - (y0: f64);
		const omfy = 1.0 - fy;
		const r0 = y0 * in_w;
		const r1 = y1 * in_w;
		const dst_row = dy * out_w;

		for (let dx = 0z; dx < out_w; dx += 1) {
			const sx = if (out_w > 1)
				((dx * (in_w - 1)): f64) / ((out_w - 1): f64)
			else
				0.0;
			const x0 = math::floorf64(sx): size;
			const x1 = if (x0 + 1 < in_w) x0 + 1 else in_w - 1;
			const fx = sx - (x0: f64);
			const omfx = 1.0 - fx;

			const v00 = gray[r0 + x0];
			const v10 = gray[r0 + x1];
			const v01 = gray[r1 + x0];
			const v11 = gray[r1 + x1];
			resized[dst_row + dx] = omfx * omfy * v00 +
				fx * omfy * v10 +
				omfx * fy * v01 +
				fx * fy * v11;
		};
	};

	const weights: [5]f64 = [1.0, 4.0, 6.0, 4.0, 1.0];
	const max_x = out_w - 1;
	const max_y = out_h - 1;

	for (let y = 0z; y < out_h; y += 1) {
		const dst_row = y * out_w;
		for (let x = 0z; x < out_w; x += 1) {
			let acc = 0.0;
			for (let ky = -2i64; ky <= 2; ky += 1) {
				const sy = clamp_coord((y: i64) + ky, max_y);
				const wy = weights[(ky + 2): size];
				const src_row = sy * out_w;
				for (let kx = -2i64; kx <= 2; kx += 1) {
					const sx = clamp_coord((x: i64) + kx, max_x);
					acc += resized[src_row + sx] * wy * weights[(kx + 2): size];
				};
			};
			blurred[dst_row + x] = acc / 256.0;
		};
	};

	let min_v = math::INF;
	let max_v = -math::INF;

	for (let y = 0z; y < out_h; y += 1) {
		const ym1 = clamp_coord((y: i64) - 1, max_y) * out_w;
		const y0 = y * out_w;
		const yp1 = clamp_coord((y: i64) + 1, max_y) * out_w;
		for (let x = 0z; x < out_w; x += 1) {
			const xm1 = clamp_coord((x: i64) - 1, max_x);
			const xp1 = clamp_coord((x: i64) + 1, max_x);
			const gx = -blurred[ym1 + xm1] + blurred[ym1 + xp1] -
				2.0 * blurred[y0 + xm1] + 2.0 * blurred[y0 + xp1] -
				blurred[yp1 + xm1] + blurred[yp1 + xp1];
			const gy = -blurred[ym1 + xm1] - 2.0 * blurred[ym1 + x] - blurred[ym1 + xp1] +
				blurred[yp1 + xm1] + 2.0 * blurred[yp1 + x] + blurred[yp1 + xp1];
			const mag = math::hypotf64(gx, gy);
			edges[y0 + x] = mag;
			if (mag < min_v) {
				min_v = mag;
			};
			if (mag > max_v) {
				max_v = mag;
			};
		};
	};

	const span = max_v - min_v;
	let min_byte: u8 = 255;
	let max_byte: u8 = 0;
	let sum: u64 = 0;

	for (let i = 0z; i < out_count; i += 1) {
		let val: u8 = 0;
		if (span >= 1e-12) {
			const scaled = math::floorf64(((edges[i] - min_v) * 255.0) / span + 0.5);
			if (scaled < 0.0) {
				val = 0;
			} else if (scaled > 255.0) {
				val = 255;
			} else {
				val = scaled: u8;
			};
		};
		pixels[i] = val;
		if (val < min_byte) {
			min_byte = val;
		};
		if (val > max_byte) {
			max_byte = val;
		};
		sum += val: u64;
	};

	const mean = (sum: f64) / (out_count: f64);
	return image_stats {
		min_byte = min_byte,
		max_byte = max_byte,
		mean = mean,
		sum = sum,
	};
};
