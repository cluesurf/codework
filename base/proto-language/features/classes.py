class BankAccount:
    def __init__(self, owner: str, balance: int) -> None:
        self.owner = owner
        self.balance = balance

    def deposit(self, amount: int) -> int:
        self.balance += amount
        return self.balance


alice = BankAccount("Alice", 100)
bob = BankAccount("Bob", 20)
updated = alice.deposit(50)
assert updated == 150
assert bob.balance == 20
print(alice.owner, alice.balance, bob.owner, bob.balance)
