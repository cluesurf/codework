struct Account { id: u32 }
struct Customer { id: u32 }

fn close_account(account: Account) -> String {
    format!("closed-{}", account.id)
}

fn main() {
    let _customer = Customer { id: 1 };
    // close_account(_customer) is rejected because Account and Customer are nominally distinct.
    println!("{}", close_account(Account { id: 1 }));
}
