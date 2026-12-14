struct Account {
    id: u32,
}

struct Customer {
    id: u32,
}

fn close_account(account: Account) -> fmtstr<11, (u32,)> {
    let id = account.id;
    f"closed-{id}"
}

#[test]
fn test_nominal_compatibility() {
    let account = Account { id: 1 };
    let message = close_account(account);
    println(message);
    // close_account(Customer { id: 1 }); // compile error: expected Account, found Customer
}
