extends RefCounted

static func dynamic_sequence() -> Array:
	var slot = 10
	var numeric_sum = slot + 5
	slot = "ten"
	var text_length = slot.length()
	return [numeric_sum, text_length]

static func run() -> Array:
	return dynamic_sequence()
