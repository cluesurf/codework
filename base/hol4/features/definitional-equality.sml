open HolKernel boolLib bossLib arithmeticTheory listTheory;

(* REFL closes alpha-equivalent identities directly in the kernel;
   EVAL normalizes closed ground terms by computation without manual lemmas. *)
val refl_id = REFL ``5n``;
val add_norm = EVAL ``2n + 3``;
val append_norm = EVAL ``APPEND [1n; 2] [3]``;

val eq_add = TRANS add_norm (REFL ``5n``);
val eq_append = TRANS append_norm (REFL ``[1n; 2; 3]``);
