struct Account {
  id: u64;
}

struct Customer {
  id: u64;
}

contract Registry {
  fn closeAccount(account: Account) -> u64 {
    return account.id;
  }

  entry verify_nominal() {
    let acc: Account = Account { id: 1 };
    guard closeAccount(acc) == 1;
    // closeAccount(Customer { id: 1 }) fails compile-time nominal type check
  }
}
