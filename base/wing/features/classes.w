class BankAccount {
  pub owner: str;
  pub var balance: num;

  new(owner: str, balance: num) {
    this.owner = owner;
    this.balance = balance;
  }

  pub deposit(amount: num): num {
    this.balance = this.balance + amount;
    return this.balance;
  }
}

let ada = new BankAccount("Ada", 100);
let grace = new BankAccount("Grace", 100);
assert(ada.deposit(50) == 150);
assert(grace.balance == 100);
