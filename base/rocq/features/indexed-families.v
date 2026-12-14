From Coq Require Import Lia.

Inductive Even : nat -> Prop :=
| EvZero : Even 0
| EvStep : forall n : nat, Even n -> Even (n + 2).

Definition even_four : Even 4 :=
  EvStep 2 (EvStep 0 EvZero).

Theorem even_three_impossible : ~ Even 3.
Proof.
  intro H.
  inversion H as [| n1 H1 E1].
  assert (n1 = 1) by lia. subst n1.
  inversion H1 as [| n2 H2 E2].
  lia.
Qed.
