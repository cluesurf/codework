(* Prefix application places each operator before its arguments. *)
Definition compute_scaled (a b c : nat) : nat :=
  Nat.mul (Nat.add a b) c.

Example prefix_first : compute_scaled 3 4 5 = 35 := eq_refl.
Example prefix_second : compute_scaled 2 6 3 = 24 := eq_refl.
