open HolKernel boolLib bossLib arithmeticTheory EmitML basis_emitTheory;

val max_nat_def = Define `
  max_nat (a : num) (b : num) = if a <= b then b else a
`;

val max_ge_left = prove (
  ``!a b. a <= max_nat a b``,
  rw [max_nat_def]
);

val check_eval = EVAL ``max_nat 3 8``;

(* EmitML extracts only computational definitions to SML, stripping all proofs. *)
val emit_spec = [EmitML.DEFN max_nat_def];
fun extractTo dir = EmitML.emitML dir ("maxNat", emit_spec);
