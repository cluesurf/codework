extends RefCounted

class BankAccount extends RefCounted:
	var owner: String
	var balance: int

	func _init(initial_owner: String, initial_balance: int) -> void:
		owner = initial_owner
		balance = initial_balance

	func deposit(amount: int) -> int:
		balance += amount
		return balance

static func run() -> Array[int]:
	var alice := BankAccount.new("Alice", 100)
	var bob := BankAccount.new("Bob", 20)
	var updated: int = alice.deposit(50)
	return [updated, bob.balance]
