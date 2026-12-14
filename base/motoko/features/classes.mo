class BankAccount(ownerName : Text, initialBalance : Nat) {
  public let owner : Text = ownerName;
  var balance : Nat = initialBalance;

  public func getBalance() : Nat {
    balance
  };

  public func deposit(amount : Nat) : Nat {
    balance += amount;
    balance
  };
};

let alice = BankAccount("Alice", 100);
let bob = BankAccount("Bob", 20);

assert (alice.deposit(50) == 150);
assert (bob.getBalance() == 20);
