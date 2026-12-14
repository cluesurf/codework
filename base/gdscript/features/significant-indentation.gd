extends RefCounted

static func classify_sign(n: int) -> String:
	if n > 0:
		return "positive"
	elif n == 0:
		return "zero"
	else:
		return "negative"

static func run() -> Array[String]:
	return [classify_sign(5), classify_sign(0), classify_sign(-2)]
