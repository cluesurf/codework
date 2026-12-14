class BankAccount {
  var _owner : String as readonly Owner
  var _balance : int as readonly Balance

  construct(owner : String, balance : int) {
    _owner = owner
    _balance = balance
  }

  function deposit(amount : int) : int {
    _balance += amount
    return _balance
  }
}

var alice = new BankAccount("Alice", 100)
var bob = new BankAccount("Bob", 20)
print(alice.deposit(50))
print(bob.Balance)
