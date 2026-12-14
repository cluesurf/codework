class BankAccount
  (@owner, @balance = 0) ->
  deposit: (amount) ->
    @balance += amount
    @balance

ada = new BankAccount "Ada", 100
grace = new BankAccount "Grace", 100
console.log ada.deposit(50), grace.balance
