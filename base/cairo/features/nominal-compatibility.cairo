#[derive(Copy, Drop)]
struct Account {
    id: u32,
}

#[derive(Copy, Drop)]
struct Customer {
    id: u32,
}

fn close_account(account: Account) -> ByteArray {
    format!("closed-{}", account.id)
}

fn main() {
    let account = Account { id: 1 };
    let _customer = Customer { id: 1 };
    // `close_account(_customer)` is rejected at compile time despite identical fields.
    assert_eq!(close_account(account), "closed-1");
}
