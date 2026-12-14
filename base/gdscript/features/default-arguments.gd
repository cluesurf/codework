extends RefCounted

static func greet(name: String, punctuation: String = "!") -> String:
	return "Hello, " + name + punctuation

static func run() -> Array[String]:
	return [greet("Ada"), greet("Ada", "?")]
