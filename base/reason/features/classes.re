class bankAccount = (accountOwner: string, initialBalance: int) => {
  as _;
  val owner: string = accountOwner;
  val mutable balance: int = initialBalance;
  pub owner = owner;
  pub balance = balance;
  pub deposit = amount => {
    balance = balance + amount;
    balance;
  };
};

let () = {
  let alice = new bankAccount("Alice", 100);
  let bob = new bankAccount("Bob", 20);
  assert(alice#deposit(50) == 150);
  assert(bob#balance == 20);
  Printf.printf("%s=%d, %s=%d\n", alice#owner, alice#balance, bob#owner, bob#balance);
};
