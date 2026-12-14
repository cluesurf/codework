class BankAccount {
    init(owner, balance) {
        self.owner = owner
        self.balance = balance
    }

    deposit(amount) {
        self.balance = self.balance + amount
        return self.balance
    }
}

ada = BankAccount("Ada", 100)
lin = BankAccount("Lin", 200)
ada.deposit(50)
print([ada.balance, lin.balance])
