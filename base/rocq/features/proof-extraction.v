From Coq Require Import Arith Lia Extraction.

Definition max_nat (a b : nat) : nat :=
  if Nat.leb b a then a else b.

Theorem max_ge_left : forall a b : nat, a <= max_nat a b.
Proof.
  intros a b. unfold max_nat.
  destruct (Nat.leb_spec b a); lia.
Qed.

Example max_example : max_nat 3 8 = 8 := eq_refl.

(* Extraction emits pure executable OCaml with all Prop proofs erased. *)
Extraction Language OCaml.
Extraction max_nat.
