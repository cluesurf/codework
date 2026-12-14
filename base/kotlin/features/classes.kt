class BankAccount(val owner: String, var balance: Int) {
    fun deposit(amount: Int): Int {
        balance += amount
        return balance
    }
}

fun main() {
    val alice = BankAccount("Alice", 100)
    val bob = BankAccount("Bob", 20)
    println(alice.deposit(50))
    println(bob.balance)
}
