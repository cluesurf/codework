class BankAccount {
  String owner;
  int balance;

  BankAccount(String owner, int balance) {
    this.owner = owner;
    this.balance = balance;
  }

  int deposit(int amount) {
    balance += amount;
    return balance;
  }
}

void setup() {
  BankAccount ada = new BankAccount("Ada", 100);
  BankAccount grace = new BankAccount("Grace", 100);
  println(ada.deposit(50) + " " + grace.balance);
  exit();
}
