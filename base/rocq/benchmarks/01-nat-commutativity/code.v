Inductive Unary : Type :=
| Zero : Unary
| Succ : Unary -> Unary.

Fixpoint add (a b : Unary) : Unary :=
  match a with
  | Zero => b
  | Succ a' => Succ (add a' b)
  end.

Theorem add_zero_left : forall a : Unary, add Zero a = a.
Proof.
  intro a.
  reflexivity.
Qed.

Theorem add_zero_right : forall a : Unary, add a Zero = a.
Proof.
  induction a as [| a' IH].
  - reflexivity.
  - simpl. rewrite IH. reflexivity.
Qed.

Lemma add_succ_right : forall a b : Unary, add a (Succ b) = Succ (add a b).
Proof.
  induction a as [| a' IH].
  - intro b. reflexivity.
  - intro b. simpl. rewrite IH. reflexivity.
Qed.

Theorem add_commutativity : forall a b : Unary, add a b = add b a.
Proof.
  induction a as [| a' IH].
  - intro b. simpl. rewrite add_zero_right. reflexivity.
  - intro b. simpl. rewrite IH. rewrite add_succ_right. reflexivity.
Qed.
