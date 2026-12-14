/*@ lemma add_zero:
  @   \forall integer n; n + 0 == n;
  @*/
// Proved via Frama-C WP interactive Coq tactic script:
// frama-c -wp -wp-prover Coq add_zero.c
// Proof. intros n. lia. Qed.
