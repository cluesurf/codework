class BankAccount:
    def __init__(self, owner, balance):
        self.owner = owner
        self.balance = balance

    def deposit(self, amount):
        self.balance += amount
        return self.balance


alice = BankAccount("Alice", 100)
bob = BankAccount("Bob", 20)
print(alice.deposit(50), bob.balance)
