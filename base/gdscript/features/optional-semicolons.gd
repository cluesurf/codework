extends RefCounted

static func sum_pair(first: int, second: int) -> int:
	var left: int = first + 1
	var right: int = second + 1
	return left + right

static func run() -> Array[int]:
	return [sum_pair(3, 4), sum_pair(0, 0)]
