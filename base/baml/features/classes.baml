class BankAccount {
  owner: string
  balance: int

  function deposit(self, amount: int) -> int {
    self.balance += amount;
    self.balance
  }
}

function main() -> void {
  let alice = BankAccount { owner: "Alice", balance: 100 };
  let bob = BankAccount { owner: "Bob", balance: 20 };
  log.info(alice.deposit(50));
  log.info(bob.balance);
}
