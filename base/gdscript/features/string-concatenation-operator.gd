extends RefCounted

static func concat_text(first: String, middle: String, last: String) -> String:
	var full_name: String = first + middle + last
	return full_name

static func run() -> Array[String]:
	return [
		concat_text("Ada", " ", "Lovelace"),
		"v" + "2",
	]
