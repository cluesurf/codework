extends RefCounted

# Inner classes act as lexical namespaces for grouping identically named helpers.
class Csv:
	static func format_row(items: PackedStringArray) -> String:
		return ",".join(items)

class Tsv:
	static func format_row(items: PackedStringArray) -> String:
		return "\t".join(items)

static func run() -> Array[String]:
	var columns := PackedStringArray(["a", "b"])
	return [Csv.format_row(columns), Tsv.format_row(columns)]
