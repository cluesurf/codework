newtype TAccount =
  MkAccount(string owner, int balance) {
    owner = "Ada" and balance = 100 or
    owner = "Ben" and balance = 40
  }

class BankAccount extends TAccount {
  string owner;
  int balance;
  BankAccount() { this = MkAccount(owner, balance) }
  string getOwner() { result = owner }
  int getBalance() { result = balance }
  bindingset[amount]
  int deposit(int amount) { result = balance + amount }
}

from BankAccount acc
select acc.getOwner(), acc.getBalance(), acc.deposit(50)
