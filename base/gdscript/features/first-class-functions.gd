extends RefCounted

static func add_one(value: int) -> int:
	return value + 1

static func square(value: int) -> int:
	return value * value

static func apply_all(operations: Array[Callable], start: int) -> int:
	var current: int = start
	for operation in operations:
		current = operation.call(current)
	return current

static func run() -> int:
	var pipeline: Array[Callable] = [add_one, square]
	return apply_all(pipeline, 3)
