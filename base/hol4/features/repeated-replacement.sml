open HolKernel boolLib bossLib arithmeticTheory;

val add_zero_rules = [ADD_0, ADD_CLAUSES];

(* REWRITE_CONV repeatedly rewrites all matching subterms to a fixed point. *)
val nested_reduced = REWRITE_CONV add_zero_rules ``(((a : num) + 0) + (0 + b)) + 0``;
val simple_reduced = REWRITE_CONV add_zero_rules ``0n + (0 + c)``;

val verified = prove (
  ``((((a : num) + 0) + (0 + b)) + 0 = a + b) /\ (0 + (0 + c) = c)``,
  rw [ADD_CLAUSES]
);
