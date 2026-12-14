extends RefCounted

static func circle_area(radius: float) -> float:
	return 3.141592653589793 * radius * radius

static func run() -> Array:
	var zero: float = 0.0
	var positive_infinity: float = 1.0 / zero
	var not_a_number: float = zero / zero
	return [
		circle_area(2.5),
		is_inf(positive_infinity),
		is_nan(not_a_number) and not_a_number != not_a_number,
	]
