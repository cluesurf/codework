From Bench Require Import code.

Definition sample_list : list nat := cons 1 (cons 4 (cons 7 nil)).

Lemma sample_list_sorted : Sorted sample_list.
Proof.
  apply sorted_cons; [reflexivity |].
  apply sorted_cons; [reflexivity |].
  apply sorted_single.
Qed.

Example inserted_sorted : Sorted (insert 5 sample_list) :=
  insert_preserves_sorted 5 sample_list sample_list_sorted.

Example inserted_value :
  insert 5 sample_list = cons 1 (cons 4 (cons 5 (cons 7 nil))) :=
  eq_refl.

Example inserted_member : member 5 (insert 5 sample_list).
Proof.
  apply (proj2 (insert_membership 5 5 sample_list)).
  left. reflexivity.
Qed.

Check insert_preserves_sorted.
Check insert_membership.
Print Assumptions insert_preserves_sorted.
Print Assumptions insert_membership.
