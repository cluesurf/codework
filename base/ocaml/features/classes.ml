class bank_account owner initial_balance =
  object
    val owner : string = owner
    val mutable balance : int = initial_balance
    method owner = owner
    method balance = balance
    method deposit amount =
      balance <- balance + amount;
      balance
  end

let () =
  let alice = new bank_account "Alice" 100 in
  let bob = new bank_account "Bob" 20 in
  assert (alice#deposit 50 = 150);
  assert (bob#balance = 20);
  Printf.printf "%s=%d, %s=%d\n" alice#owner alice#balance bob#owner bob#balance
