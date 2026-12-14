// Workaround: encode class invariants as a `Valid()` predicate required and ensured on methods.
class Account {
  var balance: int

  predicate Valid()
    reads this
  {
    balance >= 0
  }

  constructor(initial: int)
    requires initial >= 0
    ensures Valid() && balance == initial
  {
    balance := initial;
  }

  method Deposit(amount: int)
    requires Valid() && amount >= 0
    modifies this
    ensures Valid() && balance == old(balance) + amount
  {
    balance := balance + amount;
  }

  method Withdraw(amount: int)
    requires Valid() && 0 <= amount <= balance
    modifies this
    ensures Valid() && balance == old(balance) - amount
  {
    balance := balance - amount;
  }
}

method Main() {
  var account := new Account(10);
  account.Withdraw(4);
  assert account.balance == 6 && account.Valid();
  // account.Withdraw(15) is rejected because it violates amount <= balance.
  print account.balance, "\n";
}
