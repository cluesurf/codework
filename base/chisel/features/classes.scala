import chisel3._

class BankAccount(val owner: String, var balance: Double) {
  def deposit(amount: Double): Double = {
    balance += amount
    balance
  }
}

val ada = new BankAccount("Ada", 100.0)
val bob = new BankAccount("Bob", 100.0)
val adaBalance = ada.deposit(50.0)
