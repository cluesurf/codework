From Coq Require Import List.
Import ListNotations.

(* Every `Fixpoint` must pass structural termination and pattern coverage checks. *)
Fixpoint list_length {A : Type} (xs : list A) : nat :=
  match xs with
  | nil => 0
  | _ :: rest => S (list_length rest)
  end.

Example length_three : list_length [1; 2; 3] = 3 := eq_refl.

Fail Fixpoint non_terminating (n : nat) : nat :=
  non_terminating n.
