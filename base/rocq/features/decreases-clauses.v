From Coq Require Import Arith Program.Wf Lia.

Definition lex_nat (p q : nat * nat) : Prop :=
  fst p < fst q \/ (fst p = fst q /\ snd p < snd q).

Lemma wf_lex_nat : well_founded lex_nat.
Proof.
  intros [m n]. revert n.
  induction m as [m IHm] using lt_wf_ind.
  induction n as [n IHn] using lt_wf_ind.
  constructor. intros [m' n'] [Hlt | [Heq Hlt]]; simpl in *.
  - apply IHm. exact Hlt.
  - subst m'. apply IHn. exact Hlt.
Qed.

Program Fixpoint ack (p : nat * nat) {wf lex_nat p} : nat :=
  match p with
  | (0, n) => S n
  | (S m, 0) => ack (m, 1)
  | (S m, S n) => ack (m, ack (S m, n))
  end.
Next Obligation. left; simpl; lia. Qed.
Next Obligation. right; simpl; split; lia. Qed.
Next Obligation. left; simpl; inversion Heq_p; lia. Qed.
Next Obligation. exact wf_lex_nat. Qed.

(* Without a lexicographic measure, the termination checker rejects `ack`. *)
Fail Fixpoint ack_no_measure (m n : nat) : nat :=
  match m, n with
  | 0, n => S n
  | S m', 0 => ack_no_measure m' 1
  | S m', S n' => ack_no_measure m' (ack_no_measure (S m') n')
  end.
