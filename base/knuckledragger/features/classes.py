class BankAccount:
    def __init__(self, owner: str, balance: int) -> None:
        self.owner = owner
        self.balance = balance

    def deposit(self, amount: int) -> int:
        self.balance += amount
        return self.balance


ada = BankAccount("Ada", 100)
grace = BankAccount("Grace", 200)
assert ada.deposit(50) == 150
assert grace.balance == 200
