Definition base : nat := 10.

Definition add_base (x : nat) : nat :=
  x + base.

Definition caller : nat :=
  let base := 100 in
  add_base 5.

Example lexical_resolution : caller = 15 := eq_refl.
