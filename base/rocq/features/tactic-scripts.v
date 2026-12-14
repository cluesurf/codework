Theorem add_zero : forall n : nat, n + 0 = n.
Proof.
  induction n as [| k IH].
  - reflexivity.
  - simpl. rewrite IH. reflexivity.
Qed.
