extends RefCounted

static func clamp_int(value: int, lo: int, hi: int) -> int:
	if value < lo:
		return lo
	if value > hi:
		return hi
	return value

static func parse_p6_header(raw: PackedByteArray) -> Array:
	var length: int = raw.size()
	var i: int = 0
	var tokens: Array[String] = []
	while tokens.size() < 4 and i < length:
		while i < length and (raw[i] == 32 or raw[i] == 9 or raw[i] == 10 or raw[i] == 13):
			i += 1
		if i < length and raw[i] == 35:
			while i < length and raw[i] != 10:
				i += 1
			continue
		var start: int = i
		while i < length and raw[i] != 32 and raw[i] != 9 and raw[i] != 10 and raw[i] != 13 and raw[i] != 35:
			i += 1
		if i > start:
			tokens.append(raw.slice(start, i).get_string_from_ascii())

	if tokens.size() < 4 or tokens[0] != "P6" or int(tokens[3]) != 255:
		push_error("Expected binary P6 PPM with maxval 255")
		return [0, 0, 0]
	return [int(tokens[1]), int(tokens[2]), i + 1]

static func process_image(raw: PackedByteArray, out_w: int, out_h: int) -> Dictionary:
	var header: Array = parse_p6_header(raw)
	var in_w: int = header[0]
	var in_h: int = header[1]
	var offset: int = header[2]
	var in_pixels: int = in_w * in_h

	var gray := PackedFloat64Array()
	gray.resize(in_pixels)
	var p: int = offset
	for idx in range(in_pixels):
		gray[idx] = 0.299 * raw[p] + 0.587 * raw[p + 1] + 0.114 * raw[p + 2]
		p += 3

	var out_pixels: int = out_w * out_h
	var resized := PackedFloat64Array()
	resized.resize(out_pixels)
	for dy in range(out_h):
		var sy: float = float(dy * (in_h - 1)) / float(out_h - 1) if out_h > 1 else 0.0
		var y0: int = int(floor(sy))
		var y1: int = mini(y0 + 1, in_h - 1)
		var fy: float = sy - float(y0)
		var one_m_fy: float = 1.0 - fy
		var row0: int = y0 * in_w
		var row1: int = y1 * in_w
		var dst_row: int = dy * out_w
		for dx in range(out_w):
			var sx: float = float(dx * (in_w - 1)) / float(out_w - 1) if out_w > 1 else 0.0
			var x0: int = int(floor(sx))
			var x1: int = mini(x0 + 1, in_w - 1)
			var fx: float = sx - float(x0)
			var one_m_fx: float = 1.0 - fx
			resized[dst_row + dx] = (
				one_m_fx * one_m_fy * gray[row0 + x0]
				+ fx * one_m_fy * gray[row0 + x1]
				+ one_m_fx * fy * gray[row1 + x0]
				+ fx * fy * gray[row1 + x1]
			)

	var weights: Array[float] = [1.0, 4.0, 6.0, 4.0, 1.0]
	var blurred := PackedFloat64Array()
	blurred.resize(out_pixels)
	for y in range(out_h):
		var out_row: int = y * out_w
		for x in range(out_w):
			var acc: float = 0.0
			for ky in range(-2, 3):
				var sy_row: int = clamp_int(y + ky, 0, out_h - 1) * out_w
				var wy: float = weights[ky + 2]
				for kx in range(-2, 3):
					var sx_col: int = clamp_int(x + kx, 0, out_w - 1)
					acc += resized[sy_row + sx_col] * wy * weights[kx + 2]
			blurred[out_row + x] = acc / 256.0

	var edges := PackedFloat64Array()
	edges.resize(out_pixels)
	var min_val: float = INF
	var max_val: float = -INF
	for y in range(out_h):
		var ym1: int = clamp_int(y - 1, 0, out_h - 1) * out_w
		var y0: int = y * out_w
		var yp1: int = clamp_int(y + 1, 0, out_h - 1) * out_w
		for x in range(out_w):
			var l: int = clamp_int(x - 1, 0, out_w - 1)
			var r: int = clamp_int(x + 1, 0, out_w - 1)
			var tl: float = blurred[ym1 + l]
			var tc: float = blurred[ym1 + x]
			var tr: float = blurred[ym1 + r]
			var ml: float = blurred[y0 + l]
			var mr: float = blurred[y0 + r]
			var bl: float = blurred[yp1 + l]
			var bc: float = blurred[yp1 + x]
			var br: float = blurred[yp1 + r]
			var gx: float = -tl + tr - 2.0 * ml + 2.0 * mr - bl + br
			var gy: float = -tl - 2.0 * tc - tr + bl + 2.0 * bc + br
			var mag: float = sqrt(gx * gx + gy * gy)
			edges[y0 + x] = mag
			if mag < min_val:
				min_val = mag
			if mag > max_val:
				max_val = mag

	var pgm_header: PackedByteArray = ("P5\n%d %d\n255\n" % [out_w, out_h]).to_ascii_buffer()
	var pixels := PackedByteArray()
	pixels.resize(out_pixels)
	var span: float = max_val - min_val
	var min_byte: int = 255
	var max_byte: int = 0
	var pixel_sum: int = 0

	if span < 1e-12:
		pixels.fill(0)
		min_byte = 0
		max_byte = 0
	else:
		var scale: float = 255.0 / span
		for i in range(out_pixels):
			var val: int = clamp_int(int(floor((edges[i] - min_val) * scale + 0.5)), 0, 255)
			pixels[i] = val
			if val < min_byte:
				min_byte = val
			if val > max_byte:
				max_byte = val
			pixel_sum += val

	var out_bytes := PackedByteArray()
	out_bytes.append_array(pgm_header)
	out_bytes.append_array(pixels)
	var mean: float = float(pixel_sum) / float(out_pixels)
	return {
		"pgm": out_bytes,
		"min": min_byte,
		"max": max_byte,
		"mean": mean,
		"sum": pixel_sum,
	}
