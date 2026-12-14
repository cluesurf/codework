(* Library: HOL Light's Multivariate/complexes.ml provides exact complex arithmetic. *)
needs "Multivariate/complexes.ml";;

let COMPLEX_SUM = prove
  (`(Cx(&3) + Cx(&4) * ii) + (Cx(&1) - Cx(&2) * ii) = Cx(&4) + Cx(&2) * ii`,
   SIMPLE_COMPLEX_ARITH_TAC);;

let COMPLEX_PRODUCT = prove
  (`(Cx(&3) + Cx(&4) * ii) * (Cx(&1) - Cx(&2) * ii) = Cx(&11) - Cx(&2) * ii`,
   SIMPLE_COMPLEX_ARITH_TAC);;

let COMPLEX_MAGNITUDE = prove
  (`norm (Cx(&3) + Cx(&4) * ii) = &5`,
   REWRITE_TAC[complex_norm; RE_ADD; RE_MUL_II; RE_CX; IM_ADD; IM_MUL_II; IM_CX] THEN
   CONV_TAC REAL_RAT_REDUCE_CONV THEN
   MATCH_MP_TAC SQRT_UNIQUE THEN REAL_ARITH_TAC);;
