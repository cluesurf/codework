extends RefCounted

# Returns twice the supplied integer input.
static func double_value(n: int) -> int:
	return n * 2 # Multiply the input by 2.

static func run() -> Array[int]:
	return [double_value(6), double_value(-3)]
