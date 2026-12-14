class Account {
  var _id : int as readonly Id

  construct(id : int) {
    _id = id
  }
}

class Customer {
  var _id : int as readonly Id

  construct(id : int) {
    _id = id
  }
}

function closeAccount(account : Account) : String {
  return "closed-${account.Id}"
}

print(closeAccount(new Account(1)))
// closeAccount(new Customer(1)) // compile error: Customer is not Account
