module Test

open Code

let sample : list nat = [1; 4; 7]

let verify_insert_sorted () : Lemma (is_sorted (insert_sorted 5 sample)) =
  assert (is_sorted sample);
  insert_preserves_sorted 5 sample

let verify_insert_value () : Lemma (insert_sorted 5 sample == [1; 4; 5; 7]) =
  assert_norm (insert_sorted 5 sample == [1; 4; 5; 7])

let verify_insert_membership ()
  : Lemma (member 5 (insert_sorted 5 sample) /\ member 4 (insert_sorted 5 sample)) =
  insert_membership 5 5 sample;
  insert_membership 5 4 sample
