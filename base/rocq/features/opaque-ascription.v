Module Type DISTANCE.
  Parameter t : Type.
  Parameter of_int : nat -> t.
  Parameter add : t -> t -> t.
  Parameter to_int : t -> nat.
  Axiom to_int_of_int : forall n, to_int (of_int n) = n.
  Axiom to_int_add : forall a b, to_int (add a b) = to_int a + to_int b.
End DISTANCE.

Module Meters : DISTANCE.
  Definition t : Type := nat.
  Definition of_int (n : nat) : t := n.
  Definition add (a b : t) : t := a + b.
  Definition to_int (d : t) : nat := d.
  Lemma to_int_of_int : forall n, to_int (of_int n) = n. Proof. reflexivity. Qed.
  Lemma to_int_add : forall a b, to_int (add a b) = to_int a + to_int b. Proof. reflexivity. Qed.
End Meters.

Lemma add_three_four : Meters.to_int (Meters.add (Meters.of_int 3) (Meters.of_int 4)) = 7.
Proof. rewrite Meters.to_int_add, !Meters.to_int_of_int. reflexivity. Qed.

Fail Check (Meters.of_int 3 + 4).
