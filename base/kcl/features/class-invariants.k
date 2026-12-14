schema Account:
    balance: int
    check:
        balance >= 0, "balance must remain non-negative"

deposit = lambda account: Account, amount: int -> Account {
    Account { balance = account.balance + amount }
}

withdraw = lambda account: Account, amount: int -> Account {
    Account { balance = account.balance - amount }
}

opened = Account { balance = 10 }
updated = withdraw(opened, 4)
assert updated.balance == 6
# withdraw(opened, 15)  # check failure: balance must remain non-negative
