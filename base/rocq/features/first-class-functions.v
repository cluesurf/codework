From Coq Require Import List.
Import ListNotations.

Definition add_one (x : nat) : nat := x + 1.
Definition square (x : nat) : nat := x * x.

Definition apply_all (operations : list (nat -> nat)) (value : nat) : nat :=
  fold_left (fun acc fn => fn acc) operations value.

Example pipeline_result : apply_all [add_one; square] 3 = 16 := eq_refl.
