From Coq Require Import ZArith.
Open Scope Z_scope.

Fixpoint factorial_z (n : nat) : Z :=
  match n with
  | 0%nat => 1
  | S k => Z.of_nat n * factorial_z k
  end.

Definition two_pow_100 : Z := 2 ^ 100.
Definition fact_30 : Z := factorial_z 30.

Example check_pow_100 :
  two_pow_100 = 1267650600228229401496703205376 := eq_refl.
Example check_fact_30 :
  fact_30 = 265252859812191058636308480000000 := eq_refl.
