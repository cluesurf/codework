extends RefCounted

# GDScript lacks user-defined generic type parameters; Variant provides a
# polymorphic workaround while typed Array[T] enforces element types at calls.
static func first_or_default(items: Array, fallback: Variant) -> Variant:
	if items.is_empty():
		return fallback
	return items[0]

static func run() -> Array:
	var numbers: Array[int] = [10, 20]
	var empty_words: Array[String] = []
	return [
		first_or_default(numbers, 0),
		first_or_default(empty_words, "none"),
	]
