open HolKernel boolLib bossLib listTheory listRangeTheory pred_setTheory arithmeticTheory;

val even_squares_list = EVAL ``MAP (\x. x * x) (FILTER EVEN [1..10])``;

(* HOL4 also provides native comprehension syntax over sets via pred_setTheory. *)
val even_squares_set_def = Define `
  even_squares_set = { x * x | x | 1 <= x /\ x <= 10 /\ EVEN x }
`;

val list_verified = prove (
  ``MAP (\x. x * x) (FILTER EVEN [1..10]) = [4; 16; 36; 64; 100]``,
  EVAL_TAC
);
