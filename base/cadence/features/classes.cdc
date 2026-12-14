// Cadence models class-like blueprints with stateful structs or resources;
// each instance maintains independent state from the shared blueprint.
access(all) struct BankAccount {
    access(all) let owner: String
    access(all) var balance: Int

    init(owner: String, balance: Int) {
        self.owner = owner
        self.balance = balance
    }

    access(all) fun deposit(_ amount: Int): Int {
        self.balance += amount
        return self.balance
    }
}

access(all) fun main(): [Int] {
    var alice = BankAccount(owner: "Alice", balance: 100)
    var bob = BankAccount(owner: "Bob", balance: 20)
    let aliceUpdated = alice.deposit(50)
    return [aliceUpdated, bob.balance]
}
