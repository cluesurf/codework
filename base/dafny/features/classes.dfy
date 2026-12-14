class BankAccount {
  const owner: string
  var balance: int

  constructor(name: string, initialBalance: int)
    ensures owner == name && balance == initialBalance
  {
    owner := name;
    balance := initialBalance;
  }

  method Deposit(amount: int) returns (updated: int)
    requires amount >= 0
    modifies this
    ensures balance == old(balance) + amount && updated == balance
  {
    balance := balance + amount;
    updated := balance;
  }
}

method Main() {
  var alice := new BankAccount("Alice", 100);
  var bob := new BankAccount("Bob", 20);
  var newBalance := alice.Deposit(50);
  assert newBalance == 150 && bob.balance == 20;
  print alice.owner, "=", newBalance, ", ", bob.owner, "=", bob.balance, "\n";
}
