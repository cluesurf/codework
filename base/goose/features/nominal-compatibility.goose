struct Account {
    id: i32,
}

struct Customer {
    id: i32,
}

fn closeAccount(account: Account) -> i32 {
    return account.id;
}

fn main() {
    let closed = closeAccount(Account { 1 });
    // closeAccount(Customer { 1 }); // compile error: nominal type mismatch
    print(closed); // 1
}
