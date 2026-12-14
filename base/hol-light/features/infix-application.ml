(* Register divides as a right-associative infix predicate in HOL Light. *)
parse_as_infix ("divides", (12, "right"));;

let divides_def = new_definition
  `a divides b <=> (b MOD a = 0)`;;

let three_divides_twelve = prove
  (`3 divides 12`,
   REWRITE_TAC[divides_def] THEN ARITH_TAC);;

let five_not_divides_twelve = prove
  (`~(5 divides 12)`,
   REWRITE_TAC[divides_def] THEN ARITH_TAC);;
