struct Account {
    id: u32,
}

struct Customer {
    id: u32,
}

fn closeAccount(account: Account) -> u32 {
    return account.id;
}

fn runNominal() -> u32 {
    let acct = Account(1u);
    // closeAccount(Customer(1u)); // Compile error: Customer is not Account
    return closeAccount(acct);
}
