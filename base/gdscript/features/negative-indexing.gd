extends RefCounted

static func tail_pair(items: Array[int]) -> Array[int]:
	return [items[-1], items[-2]]

static func run() -> Array[int]:
	return tail_pair([10, 20, 30, 40, 50])
