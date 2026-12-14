open HolKernel boolLib bossLib integerTheory;

(* Functions defined inside HOL4's higher-order logic via Define are strictly
   pure: the object logic contains no I/O primitives or mutable references. *)
val square_sum_def = Define `
  square_sum (a : int) (b : int) : int = a * a + b * b
`;

val check_square_sum = prove (
  ``square_sum 3 4 = 25``,
  EVAL_TAC
);
