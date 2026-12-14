library "classes";

class BankAccount {
  var owner: String;
  var balance: i32;

  fn Deposit[addr self: Self*](amount: i32) -> i32 {
    self->balance += amount;
    return self->balance;
  }
}

fn VerifyAccounts() -> (i32, i32) {
  var alice: BankAccount = {.owner = "Alice", .balance = 100};
  var bob: BankAccount = {.owner = "Bob", .balance = 20};
  let updated_alice: i32 = alice.Deposit(50);
  return (updated_alice, bob.balance);
}
