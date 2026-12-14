export class BankAccount {
  owner: string;
  balance: i32;

  constructor(owner: string, balance: i32) {
    this.owner = owner;
    this.balance = balance;
  }

  deposit(amount: i32): i32 {
    this.balance += amount;
    return this.balance;
  }
}

const alice = new BankAccount("Alice", 100);
const bob = new BankAccount("Bob", 20);
assert(alice.deposit(50) == 150);
assert(bob.balance == 20);
