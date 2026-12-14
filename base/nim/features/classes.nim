type
  BankAccount = ref object
    owner: string
    balance: int

proc newBankAccount(owner: string, balance: int): BankAccount =
  BankAccount(owner: owner, balance: balance)

proc deposit(account: BankAccount, amount: int): int =
  account.balance += amount
  account.balance

let alice = newBankAccount("Alice", 100)
let bob = newBankAccount("Bob", 20)
echo alice.deposit(50)
echo bob.balance
