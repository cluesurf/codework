From Coq Require Import Nat.

Definition divides (a b : nat) : bool :=
  Nat.eqb (b mod a) 0.

Infix "`divides`" := divides (at level 70, no associativity).

Example divides_true : (3 `divides` 12) = true := eq_refl.
Example divides_false : (5 `divides` 12) = false := eq_refl.
