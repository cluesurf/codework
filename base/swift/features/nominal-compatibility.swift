struct Account {
    let id: Int
}

struct Customer {
    let id: Int
}

func closeAccount(_ account: Account) -> String {
    "closed-\(account.id)"
}

print(closeAccount(Account(id: 1)))
// closeAccount(Customer(id: 1)) fails compilation: incompatible nominal types
