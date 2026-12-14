extends RefCounted

var probe_count: int = 0

func probe_side_effect() -> bool:
	probe_count += 1
	return true

func safe_divides(divisor: int, dividend: int) -> bool:
	return divisor != 0 and (dividend % divisor == 0)

func run() -> Array:
	var divides_zero: bool = safe_divides(0, 10)
	var short_or: bool = true or probe_side_effect()
	return [divides_zero, short_or, probe_count]
