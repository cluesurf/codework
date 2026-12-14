class BankAccount
  new: (@owner, @balance = 0) =>
  deposit: (amount) =>
    @balance += amount
    @balance

ada = BankAccount "Ada", 100
lin = BankAccount "Lin", 100
print ada\deposit(50), lin.balance
