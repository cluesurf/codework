extends RefCounted

static func run() -> Array[int]:
	var left_shift: int = 3 << 2
	var arithmetic_right: int = -16 >> 2
	var unsigned_right_32: int = ((-16) & 0xFFFFFFFF) >> 2
	return [left_shift, arithmetic_right, unsigned_right_32]
