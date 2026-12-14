extends RefCounted

static func sum_even_range(start: int, stop: int, step: int) -> int:
	var total: int = 0
	for value in range(start, stop + 1, step):
		total += value
	return total

static func run() -> int:
	return sum_even_range(2, 10, 2)
