extends RefCounted

static func string_length_or_minus_one(value: Variant) -> int:
	if value is String:
		var text := value as String
		return text.length()
	return -1

static func run() -> Array[int]:
	return [string_length_or_minus_one("hello"), string_length_or_minus_one(42)]
