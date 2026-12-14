class BankAccount {
  final String owner;
  int balance;

  BankAccount(this.owner, this.balance);

  int deposit(int amount) {
    balance += amount;
    return balance;
  }
}

void main() {
  final alice = BankAccount('Alice', 100);
  final bob = BankAccount('Bob', 20);
  print(alice.deposit(50));
  print(bob.balance);
}
