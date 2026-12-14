(* Workaround: functions defined inside the HOL object logic cannot perform I/O or mutation. *)
let square_sum = new_definition
  `square_sum (a:int) (b:int) = a * a + b * b`;;

(* Any OCaml side effect like print_endline cannot appear inside a HOL logic term. *)
let SQUARE_SUM_CHECK = prove
  (`square_sum (&3) (&4) = &25`,
   REWRITE_TAC[square_sum] THEN INT_ARITH_TAC);;
