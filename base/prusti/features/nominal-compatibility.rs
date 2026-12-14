struct Account {
    id: u32,
}

struct Customer {
    id: u32,
}

fn close_account(account: Account) -> String {
    format!("closed-{}", account.id)
}

fn main() {
    let account = Account { id: 1 };
    let customer = Customer { id: 1 };
    // Passing `Customer { id: 1 }` to `close_account` fails nominal type checking.
    assert_eq!(close_account(account), "closed-1");
    assert_eq!(customer.id, 1);
}
