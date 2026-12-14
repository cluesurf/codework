extends RefCounted

static func run() -> Array[int]:
	var mask_a: int = 0b1100
	var mask_b: int = 0b1010
	var bit_and: int = mask_a & mask_b
	var bit_or: int = mask_a | mask_b
	var bit_xor: int = mask_a ^ mask_b
	var bit_not: int = (~mask_a) & 0b1111
	return [bit_and, bit_or, bit_xor, bit_not]
