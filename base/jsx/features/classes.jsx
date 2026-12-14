export class BankAccount {
  constructor(owner, balance) {
    this.owner = owner
    this.balance = balance
  }

  deposit(amount) {
    this.balance += amount
    return this.balance
  }
}

export const alice = new BankAccount('Alice', 100)
export const bob = new BankAccount('Bob', 20)
alice.deposit(50)
