struct Account {
  id : Int
}

struct Customer {
  id : Int
}

fn close_account(account : Account) -> String {
  "closed-\{account.id}"
}

fn main {
  let account : Account = { id: 1 }
  let _customer : Customer = { id: 1 }
  // close_account(_customer) // compile error: expected Account, found Customer
  println(close_account(account))
}
