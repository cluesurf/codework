From Coq Require Import ZArith.
Open Scope Z_scope.

(* Gallina functions are total and pure with no I/O or global mutation primitives. *)
Definition square_sum (a b : Z) : Z :=
  a * a + b * b.

Example square_sum_3_4 : square_sum 3 4 = 25 := eq_refl.

Theorem referential_transparency :
  forall a b : Z, square_sum a b = square_sum a b.
Proof.
  intros a b. reflexivity.
Qed.
