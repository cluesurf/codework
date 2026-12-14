let unary_INDUCT, unary_RECURSION =
  define_type "unary = Zero | Succ unary";;

let add_unary = define
  `(add_unary Zero b = b) /\
   (add_unary (Succ a) b = Succ (add_unary a b))`;;

let ADD_ZERO_LEFT = prove
  (`!a. add_unary Zero a = a`,
   REWRITE_TAC[add_unary]);;

let ADD_ZERO_RIGHT = prove
  (`!a. add_unary a Zero = a`,
   MATCH_MP_TAC unary_INDUCT THEN
   ASM_REWRITE_TAC[add_unary]);;

let ADD_SUCC_RIGHT = prove
  (`!a b. add_unary a (Succ b) = Succ (add_unary a b)`,
   MATCH_MP_TAC unary_INDUCT THEN
   ASM_REWRITE_TAC[add_unary]);;

let ADD_COMMUTATIVITY = prove
  (`!a b. add_unary a b = add_unary b a`,
   MATCH_MP_TAC unary_INDUCT THEN
   ASM_REWRITE_TAC[add_unary; ADD_ZERO_RIGHT; ADD_SUCC_RIGHT]);;
