From Coq Require Import Basics.
Open Scope program_scope.

Definition increment (x : nat) : nat := x + 1.
Definition square (x : nat) : nat := x * x.

Definition square_after_increment : nat -> nat :=
  compose square increment.

Example composed_four : square_after_increment 4 = 25 := eq_refl.
