class BankAccount {
    let owner: String
    private(set) var balance: Int

    init(owner: String, balance: Int) {
        self.owner = owner
        self.balance = balance
    }

    func deposit(_ amount: Int) -> Int {
        balance += amount
        return balance
    }
}

let alice = BankAccount(owner: "Alice", balance: 100)
let bob = BankAccount(owner: "Bob", balance: 20)
print(alice.deposit(50))
print(bob.balance)
