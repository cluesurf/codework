extends RefCounted

static func make_adder(step: int) -> Callable:
	return func(value: int) -> int:
		return value + step

static func run() -> Array[int]:
	var add_five: Callable = make_adder(5)
	var add_ten: Callable = make_adder(10)
	return [add_five.call(7), add_ten.call(3)]
