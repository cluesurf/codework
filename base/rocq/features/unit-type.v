Definition record_ping : unit := tt.

Definition verify_unit : bool :=
  let done := record_ping in
  match done with
  | tt => true
  end.

Lemma unit_unique : forall u : unit, u = tt.
Proof.
  intros []. reflexivity.
Qed.

Example verify_unit_true : verify_unit = true := eq_refl.
