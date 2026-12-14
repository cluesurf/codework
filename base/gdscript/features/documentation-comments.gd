## Numeric helpers with Godot editor documentation comments.
extends RefCounted

## Doubles an integer input and returns the scaled result.
## [param n]: integer value to double.
## Returns [code]n * 2[/code].
static func double(n: int) -> int:
	return n * 2

static func run() -> int:
	return double(6)
