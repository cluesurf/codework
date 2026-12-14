extends RefCounted

static func is_weekend(day: String) -> bool:
	match day:
		"Sat", "Sun":
			return true
		_:
			return false

static func run() -> Array[bool]:
	return [is_weekend("Sat"), is_weekend("Sun"), is_weekend("Mon")]
