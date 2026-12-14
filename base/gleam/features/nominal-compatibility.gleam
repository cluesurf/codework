import gleam/int

pub type Account {
  Account(id: Int)
}

pub type Customer {
  Customer(id: Int)
}

pub fn close_account(account: Account) -> String {
  "closed-" <> int.to_string(account.id)
}

pub fn demo() -> String {
  let _customer = Customer(id: 1)
  // Calling close_account(_customer) fails type checking despite identical fields.
  close_account(Account(id: 1))
}
