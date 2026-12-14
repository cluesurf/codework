extends RefCounted

static func sum_middle_slice() -> int:
	var items: Array[int] = [10, 20, 30, 40, 50]
	var middle: Array[int] = items.slice(1, 4)
	var total: int = 0
	for value in middle:
		total += value
	return total

static func run() -> int:
	return sum_middle_slice()
