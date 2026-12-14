class BankAccount {
  constructor(owner, balance) {
    this.owner = owner
    this.balance = balance
  }

  deposit(amount) {
    this.balance += amount
    return this.balance
  }
}

const alice = new BankAccount('Alice', 100)
const bob = new BankAccount('Bob', 20)

console.log(alice.deposit(50))
console.log(bob.balance)
