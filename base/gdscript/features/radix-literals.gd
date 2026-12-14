extends RefCounted

# GDScript supports native binary (0b) and hexadecimal (0x) integer literals.
# Base-8 values are computed or parsed explicitly because 0o literals are omitted.
static func check_radices() -> bool:
	var binary_value: int = 0b101010
	var octal_value: int = 5 * 8 + 2
	var hex_value: int = 0x2A
	return binary_value == 42 and octal_value == 42 and hex_value == 42

static func run() -> bool:
	return check_radices()
