class Account(val id: Int)
class Customer(val id: Int)

fun closeAccount(account: Account): String = "closed-${account.id}"

println(closeAccount(Account(1)))
// closeAccount(Customer(1)) // compile-time error: Customer is not Account
