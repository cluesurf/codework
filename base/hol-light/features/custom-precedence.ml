(* Declare binary operator +++ in HOL Light with precedence 20 (tighter than + at 16). *)
parse_as_infix ("+++", (20, "right"));;

let plus_mul_def = new_definition
  `a +++ b = a * b + 1`;;

let eval_left = prove
  (`1 + 2 +++ 3 = 8`,
   REWRITE_TAC[plus_mul_def] THEN ARITH_TAC);;

let eval_right = prove
  (`2 +++ 3 + 1 = 8`,
   REWRITE_TAC[plus_mul_def] THEN ARITH_TAC);;
