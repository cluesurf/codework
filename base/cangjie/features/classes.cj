class BankAccount {
    public let owner: String
    public var balance: Int64

    public init(owner: String, balance: Int64) {
        this.owner = owner
        this.balance = balance
    }

    public func deposit(amount: Int64): Int64 {
        this.balance += amount
        return this.balance
    }
}

main() {
    let alice = BankAccount("Alice", 100)
    let bob = BankAccount("Bob", 20)
    println(alice.deposit(50))
    println(bob.balance)
}
