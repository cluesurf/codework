class BankAccount {
  construct new(owner, balance) {
    _owner = owner
    _balance = balance
  }
  balance { _balance }
  deposit(amount) {
    _balance = _balance + amount
    return _balance
  }
}

var ada = BankAccount.new("Ada", 100)
var lin = BankAccount.new("Lin", 100)
ada.deposit(50)
System.print([ada.balance, lin.balance])
