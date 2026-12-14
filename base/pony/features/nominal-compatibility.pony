class val Account
  let id: U64
  new val create(id': U64) => id = id'

class val Customer
  let id: U64
  new val create(id': U64) => id = id'

primitive Accounts
  fun close_account(account: Account): String =>
    "closed-" + account.id.string()

actor Main
  new create(env: Env) =>
    env.out.print(Accounts.close_account(Account(1))) // closed-1
    // Accounts.close_account(Customer(1)) // compile error: Customer is not Account
