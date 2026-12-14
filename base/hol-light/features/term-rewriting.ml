(* Define Peano addition rewrite rules and normalize terms to normal form. *)
let peano_INDUCT, peano_RECURSION =
  define_type "peano = Zero | S peano";;

let add_rules = new_recursive_definition peano_RECURSION
  `(!y. add Zero y = y) /\
   (!x y. add (S x) y = S (add x y))`;;

let reduced_sum =
  PURE_REWRITE_CONV [add_rules] `add (S (S Zero)) (S Zero)`;;

let reduced_base =
  PURE_REWRITE_CONV [add_rules] `add Zero (S Zero)`;;

let SUM_CHECK = prove
  (`add (S (S Zero)) (S Zero) = S (S (S Zero))`,
   PURE_REWRITE_TAC[add_rules] THEN REFL_TAC);;
