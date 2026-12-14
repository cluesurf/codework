# KCL models independent stateful entities as immutable schemas plus pure transforms.
schema BankAccount:
    owner: str
    balance: int = 0

deposit = lambda account: BankAccount, amount: int -> BankAccount {
    BankAccount {
        owner = account.owner
        balance = account.balance + amount
    }
}

alice = BankAccount { owner = "Alice", balance = 100 }
aliceUpdated = deposit(alice, 50)
bob = BankAccount { owner = "Bob", balance = 20 }

assert aliceUpdated.balance == 150
assert alice.balance == 100
assert bob.balance == 20
