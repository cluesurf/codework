extends RefCounted

static func load_raw(flag):
	if flag:
		return 21
	return "bad"

static func double_count(n: int) -> int:
	return n * 2

static func run() -> int:
	var raw_value = load_raw(true)
	# Passing load_raw(false) triggers a runtime type error at the typed boundary.
	return double_count(raw_value)
