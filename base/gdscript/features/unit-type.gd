extends RefCounted

var ping_count: int = 0

func record_ping() -> void:
	ping_count += 1

func verify_unit() -> bool:
	var done: Variant = Callable(self, "record_ping").call()
	return done == null and ping_count == 1
