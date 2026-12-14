extends RefCounted

static func parse_matrices(content: String) -> Array:
	var tokens: Array[String] = []
	var current: String = ""
	for index in range(content.length()):
		var code: int = content.unicode_at(index)
		if code == 32 or code == 9 or code == 10 or code == 13:
			if current.length() > 0:
				tokens.append(current)
				current = ""
		else:
			current += content[index]
	if current.length() > 0:
		tokens.append(current)

	var size: int = int(tokens[0])
	var count: int = size * size
	var left := PackedFloat64Array()
	var right := PackedFloat64Array()
	left.resize(count)
	right.resize(count)
	for i in range(count):
		left[i] = float(tokens[1 + i])
		right[i] = float(tokens[1 + count + i])
	return [size, left, right]

static func multiply_matrices(size: int, left: PackedFloat64Array, right: PackedFloat64Array) -> PackedStringArray:
	var count: int = size * size
	var product := PackedFloat64Array()
	product.resize(count)
	product.fill(0.0)

	for row in range(size):
		var row_offset: int = row * size
		for pivot in range(size):
			var factor: float = left[row_offset + pivot]
			var pivot_offset: int = pivot * size
			for col in range(size):
				product[row_offset + col] += factor * right[pivot_offset + col]

	var trace: float = 0.0
	for i in range(size):
		trace += product[i * size + i]

	var total_sum: float = 0.0
	for i in range(count):
		total_sum += product[i]

	var mid: int = size / 2
	var c00: float = product[0]
	var cmid: float = product[mid * size + mid]
	var clast: float = product[count - 1]

	var lines := PackedStringArray()
	lines.append("size %d" % size)
	lines.append("trace %.6f" % trace)
	lines.append("sum %.6f" % total_sum)
	lines.append("corners %.6f %.6f %.6f" % [c00, cmid, clast])
	return lines
