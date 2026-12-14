extends RefCounted

static func line_total(unit_price: int, quantity: int) -> int:
	return unit_price * quantity

static func run() -> int:
	return line_total(15, 3)
