#Requires AutoHotkey v2.0

class BankAccount {
    __New(owner, balance) {
        this.owner := owner
        this.balance := balance
    }

    Deposit(amount) {
        this.balance += amount
        return this.balance
    }
}

ada := BankAccount("Ada", 100)
lin := BankAccount("Lin", 200)
ada.Deposit(50) ; ada.balance == 150, lin.balance == 200
