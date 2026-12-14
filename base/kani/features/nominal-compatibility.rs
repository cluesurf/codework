struct Account {
    identifier: u32,
}

struct Customer {
    identifier: u32,
}

fn close_account(account: Account) -> String {
    format!("closed-{}", account.identifier)
}

#[kani::proof]
fn verify_nominal_compatibility() {
    let account = Account { identifier: 1 };
    let customer = Customer { identifier: 1 };
    // close_account(customer) fails at compile time despite identical field layout.
    assert_eq!(close_account(account), "closed-1");
    assert_eq!(customer.identifier, 1);
}
