extends RefCounted

const COLORS: Array[String] = [
	"red",
	"green",
	"blue",
]

static func join_two(
	first: String,
	second: String,
) -> String:
	return first + "-" + second

static func run() -> Array:
	return [COLORS.size(), join_two("red", "blue",)]
