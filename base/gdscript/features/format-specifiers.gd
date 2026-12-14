extends RefCounted

static func format_row(label: String, value: float) -> String:
	var row: String = "%-6s=%.2f" % [label, value]
	return row

static func run() -> Array[String]:
	return [
		format_row("pi", 3.14159),
		format_row("e", 2.71828),
	]
