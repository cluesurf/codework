extends RefCounted

static func apply_twice(operation: Callable, value: int) -> int:
	return operation.call(operation.call(value))

static func run() -> Array[int]:
	var add_three := func(x: int) -> int: return x + 3
	var double_value := func(x: int) -> int: return x * 2
	return [apply_twice(add_three, 4), apply_twice(double_value, 3)]
