extends RefCounted

static func total_chars(words: Array[String]) -> int:
	var total: int = 0
	for word in words:
		total += word.length()
	return total

static func run() -> Array[int]:
	return [total_chars(["ant", "bear", "cat"]), total_chars([])]
