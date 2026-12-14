class BankAccount {
  const Str owner
  Int balance

  new make(Str owner, Int balance) {
    this.owner = owner
    this.balance = balance
  }

  Int deposit(Int amount) {
    balance += amount
    return balance
  }
}

class Classes {
  static Void main() {
    alice := BankAccount("Alice", 100)
    bob := BankAccount("Bob", 20)
    echo(alice.deposit(50))
    echo(bob.balance)
  }
}
