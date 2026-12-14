extends RefCounted

var base: int = 10

func add_base(value: int) -> int:
	return value + base

func run_with_local_base() -> int:
	@warning_ignore("shadowed_variable")
	var base: int = 100
	var _unused: int = base
	return add_base(5)
