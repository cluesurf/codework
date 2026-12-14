data class Account(val id: Int)
data class Customer(val id: Int)

fun closeAccount(account: Account): String = "closed-${account.id}"

fun main() {
    println(closeAccount(Account(1)))
    // closeAccount(Customer(1)) // compile-time type error: nominal mismatch
}
