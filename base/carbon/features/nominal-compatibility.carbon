library "nominal_compatibility";

class Account {
  var id: i32;
}

class Customer {
  var id: i32;
}

fn CloseAccount(account: Account) -> i32 {
  return account.id;
}

fn VerifyNominal() -> i32 {
  let account: Account = {.id = 1};
  // Calling CloseAccount(Customer{.id = 1}) fails at compile time.
  return CloseAccount(account);
}
