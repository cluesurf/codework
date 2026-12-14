extends RefCounted

static func run() -> Array:
	# GDScript ** is left-associative and binds tighter than unary minus (-2 ** 2 == -4).
	var left_grouped: float = 2 ** 3 ** 2
	var right_grouped: float = 2 ** (3 ** 2)
	var negated_power: float = -2 ** 2
	var simple_power: float = 3 ** 4
	return [left_grouped, right_grouped, negated_power, simple_power]
