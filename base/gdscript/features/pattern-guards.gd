extends RefCounted

static func compare_pair(pair: Array[int]) -> String:
	match pair:
		[var x, var y] when x == y:
			return "equal"
		[var x, var y] when x > y:
			return "greater"
		[var x, var y] when x < y:
			return "less"
		_:
			return "invalid"

static func run() -> Array[String]:
	return [
		compare_pair([3, 3]),
		compare_pair([5, 2]),
		compare_pair([1, 4]),
	]
