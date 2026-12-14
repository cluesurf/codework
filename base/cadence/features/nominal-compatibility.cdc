access(all) struct Account {
    access(all) let id: Int
    init(_ id: Int) {
        self.id = id
    }
}

access(all) struct Customer {
    access(all) let id: Int
    init(_ id: Int) {
        self.id = id
    }
}

access(all) fun closeAccount(_ account: Account): String {
    return "closed-\(account.id)"
}

access(all) fun main(): String {
    let account = Account(1)
    // closeAccount(Customer(1)) fails at compile time because types are nominal.
    return closeAccount(account)
}
