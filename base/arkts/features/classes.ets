export class BankAccount {
  owner: string;
  balance: number;

  constructor(owner: string, balance: number) {
    this.owner = owner;
    this.balance = balance;
  }

  deposit(amount: number): number {
    this.balance += amount;
    return this.balance;
  }
}

const alice: BankAccount = new BankAccount("Alice", 100);
const bob: BankAccount = new BankAccount("Bob", 20);

console.log(alice.deposit(50));
console.log(bob.balance);
