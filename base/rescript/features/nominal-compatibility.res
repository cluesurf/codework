module Account = {
  type t = {id: int}
}

module Customer = {
  type t = {id: int}
}

let closeAccount = (account: Account.t): string =>
  `closed-${Int.toString(account.id)}`

let account: Account.t = {id: 1}
let customer: Customer.t = {id: 1}
ignore(customer)
// `closeAccount(customer)` fails at compile time because Customer.t != Account.t.

let status = closeAccount(account)
assert(status == "closed-1")
Console.log(status)
