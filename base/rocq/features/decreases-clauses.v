From Coq Require Import Arith Program.Wf Lia.

Definition lex_nat (p q : nat * nat) : Prop :=
  fst p < fst q \/ (fst p = fst q /\ snd p < snd q).

Lemma wf_lex_nat : well_founded lex_nat.
Proof.
  intros [m n]. revert n.
  induction m as [m IHm] using lt_wf_ind.
  induction n as [n IHn] using lt_wf_ind.
  constructor. intros [m' n'] [Hlt | [Heq Hlt]].
  - apply IHm. exact Hlt.
  - rewrite <- Heq. apply IHn. exact Hlt.
Qed.

Program Fixpoint ack (p : nat * nat) {wf lex_nat p} : nat :=
  match p with
  | (0, n) => S n
  | (S m, 0) => ack (m, 1)
  | (S m, S n) => ack (m, ack (S m, n))
  end.
Next Obligation. left. lia. Qed.
Next Obligation. right. split; lia. Qed.
Next Obligation. left. lia. Qed.
Next Obligation. exact wf_lex_nat. Qed.

Example ack_two_three : ack (2, 3) = 9.
Proof. vm_compute. reflexivity. Qed.
