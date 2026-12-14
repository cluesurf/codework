extends RefCounted

static func handle(event: Dictionary) -> int:
	match event:
		{"type": "click", "x": var x, ..}:
			return int(x)
		_:
			return -1

static func run() -> Array[int]:
	return [
		handle({"type": "click", "x": 42, "y": 9}),
		handle({"type": "hover", "x": 10}),
	]
