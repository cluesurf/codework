open HolKernel boolLib bossLib listTheory;

(* HOL4's TotalDefn.Define checks coverage and structural termination before
   admitting a recursive function into the logic. *)
val list_length_def = Define `
  (list_length [] = 0n) /\
  (list_length (x :: xs) = SUC (list_length xs))
`;

val sample_length = prove (
  ``list_length [1n; 2; 3] = 3``,
  EVAL_TAC
);
