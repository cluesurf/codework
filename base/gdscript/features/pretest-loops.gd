extends RefCounted

static func halvings(n: int) -> int:
	var current: int = n
	var steps: int = 0
	while current > 1:
		@warning_ignore("integer_division")
		current = current / 2
		steps += 1
	return steps

static func run() -> Array[int]:
	return [halvings(16), halvings(1)]
