class BankAccount
  constructor: (@owner, @balance = 0) ->
  deposit: (amount) ->
    @balance += amount

ada = new BankAccount "Ada", 100
ben = new BankAccount "Ben", 100
ada.deposit 50
console.log ada.balance, ben.balance
