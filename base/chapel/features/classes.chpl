class BankAccount {
  var owner: string;
  var balance: int;

  proc deposit(amount: int): int {
    this.balance += amount;
    return this.balance;
  }
}

var alice = new BankAccount("Alice", 100);
var bob = new BankAccount("Bob", 20);

assert(alice.deposit(50) == 150);
assert(bob.balance == 20);
writeln("alice=", alice.balance, " bob=", bob.balance);
