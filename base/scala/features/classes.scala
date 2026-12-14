class BankAccount(val owner: String, private var currentBalance: Int):
  def balance: Int = currentBalance
  def deposit(amount: Int): Int =
    currentBalance += amount
    currentBalance

@main def run(): Unit =
  val alice = BankAccount("Alice", 100)
  val bob = BankAccount("Bob", 20)
  println(alice.deposit(50))
  println(bob.balance)
