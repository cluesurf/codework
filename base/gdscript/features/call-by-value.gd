extends RefCounted

static func add_ten_locally(amount: int) -> int:
	amount = amount + 10
	return amount

static func run() -> Array[int]:
	var price: int = 50
	var updated: int = add_ten_locally(price)
	return [updated, price]
