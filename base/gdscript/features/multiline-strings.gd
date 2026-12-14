extends RefCounted

const ADDRESS: String = """Line 1
Line 2"""

static func count_lines() -> int:
	var lines: PackedStringArray = ADDRESS.split("\n")
	return lines.size()

static func run() -> int:
	return count_lines()
