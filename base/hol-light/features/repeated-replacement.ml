(* PURE_REWRITE_CONV repeatedly applies equational rules until a fixed point. *)
let ADD_ZERO_RULES = prove
  (`(!x. x + 0 = x) /\ (!x. 0 + x = x)`,
   REWRITE_TAC[ADD_CLAUSES]);;

let simplify_nested =
  PURE_REWRITE_CONV [ADD_ZERO_RULES] `((a + 0) + (0 + b)) + 0`;;

let simplify_single =
  PURE_REWRITE_CONV [ADD_ZERO_RULES] `0 + (0 + c)`;;

let NESTED_CHECK = prove
  (`((a + 0) + (0 + b)) + 0 = a + b`,
   PURE_REWRITE_TAC[ADD_ZERO_RULES] THEN REFL_TAC);;
