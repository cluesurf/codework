Definition multiply (a b : nat) : nat := a * b.

Definition double : nat -> nat := multiply 2.

Example double_nine : double 9 = 18 := eq_refl.
