extends RefCounted

static func positive_ratio(numerator: int, denominator: int) -> int:
	assert(denominator > 0, "denominator must be positive")
	@warning_ignore("integer_division")
	return numerator / denominator

static func run() -> int:
	return positive_ratio(10, 2)
