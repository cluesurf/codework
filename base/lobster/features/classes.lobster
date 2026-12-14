// Reference class with mutable per-instance state and methods
class BankAccount:
    owner: string
    balance: int

    def deposit(amount: int) -> int:
        balance += amount
        return balance

let alice = BankAccount { "Alice", 100 }
let bob = BankAccount { "Bob", 100 }
let updated = alice.deposit(50)
assert updated == 150 and bob.balance == 100
