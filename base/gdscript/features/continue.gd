extends RefCounted

static func sum_positive(items: Array[int]) -> int:
	var total: int = 0
	for item in items:
		if item < 0:
			continue
		total += item
	return total

static func run() -> Array[int]:
	return [sum_positive([3, -1, 4, -2, 5]), sum_positive([-5, -1])]
