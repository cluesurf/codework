Definition add_ten_locally (amount : nat) : nat :=
  let amount := amount + 10 in
  amount.

Definition inspect_call (price : nat) : nat * nat :=
  (add_ten_locally price, price).

(* `cbv` evaluates arguments by value; the caller's `price` remains unchanged. *)
Example call_fifty : inspect_call 50 = (60, 50) := eq_refl.
Example call_zero : inspect_call 0 = (10, 0) := eq_refl.
