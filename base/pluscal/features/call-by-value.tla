---- MODULE CallByValue ----
EXTENDS Integers
(* --algorithm ValuePassing {
  variables price = 50, updated = 0;
  procedure AddTenLocally(amount) {
    Step: amount := amount + 10;
    Save: updated := amount;
    return;
  }
  {
    Invoke: call AddTenLocally(price);
  }
} *)
====
