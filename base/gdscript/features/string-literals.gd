extends RefCounted

static func build_greeting() -> Array:
	var greeting: String = "Hello, \"world\"\n"
	return [greeting, greeting.length()]

static func run() -> Array:
	return build_greeting()
