open HolKernel boolLib bossLib arithmeticTheory;

val _ = set_fixity "+++" (Infixl 550);

val triple_plus_def = Define `
  (a +++ b) = a * b + 1n
`;

(* '+' has precedence 500 in HOL4, so '+++' at 550 binds 2 +++ 3 first. *)
val left_nested = EVAL ``1 + 2 +++ 3``;
val right_nested = EVAL ``2 +++ 3 + 1``;

val prec_check = prove (
  ``(1 + 2 +++ 3 = 8) /\ (2 +++ 3 + 1 = 8)``,
  rw [triple_plus_def]
);
