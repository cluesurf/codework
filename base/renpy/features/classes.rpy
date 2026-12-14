init python:
    class BankAccount:
        def __init__(self, owner, balance):
            self.owner = owner
            self.balance = balance

        def deposit(self, amount):
            self.balance += amount
            return self.balance

label start:
    $ ada = BankAccount("Ada", 100)
    $ lin = BankAccount("Lin", 100)
    $ ada.deposit(50)
    "Ada: [ada.balance], Lin: [lin.balance]"
    return
