let is_sorted = define
  `(is_sorted ([]:num list) = T) /\
   (is_sorted [x] = T) /\
   (is_sorted (CONS x (CONS y rest)) = (x <= y /\ is_sorted (CONS y rest)))`;;

let insert_sorted = define
  `(insert_sorted (x:num) [] = [x]) /\
   (insert_sorted x (CONS head tail) =
      if x <= head then CONS x (CONS head tail)
      else CONS head (insert_sorted x tail))`;;

let INSERT_SORTED_CONS = prove
  (`!x head tail.
      is_sorted (CONS head tail) /\ ~(x <= head) /\ is_sorted (insert_sorted x tail)
      ==> is_sorted (CONS head (insert_sorted x tail))`,
   GEN_TAC THEN GEN_TAC THEN LIST_INDUCT_TAC THEN
   REWRITE_TAC[is_sorted; insert_sorted] THENL
   [ARITH_TAC;
    COND_CASES_TAC THEN REWRITE_TAC[is_sorted] THEN ARITH_TAC]);;

let INSERT_PRESERVES_SORTED = prove
  (`!xs x. is_sorted xs ==> is_sorted (insert_sorted x xs)`,
   LIST_INDUCT_TAC THEN REWRITE_TAC[is_sorted; insert_sorted] THEN
   GEN_TAC THEN COND_CASES_TAC THENL
   [DISCH_TAC THEN ASM_REWRITE_TAC[is_sorted];
    DISCH_TAC THEN MATCH_MP_TAC INSERT_SORTED_CONS THEN
    ASM_REWRITE_TAC[] THEN FIRST_X_ASSUM MATCH_MP_TAC THEN
    UNDISCH_TAC `is_sorted (CONS h t)` THEN
    SPEC_TAC (`t:num list`, `t:num list`) THEN
    LIST_INDUCT_TAC THEN REWRITE_TAC[is_sorted] THEN MESON_TAC[]]);;

let INSERT_MEMBERSHIP = prove
  (`!xs x y. MEM y (insert_sorted x xs) <=> (y = x \/ MEM y xs)`,
   LIST_INDUCT_TAC THEN REWRITE_TAC[insert_sorted; MEM] THEN
   GEN_TAC THEN GEN_TAC THEN COND_CASES_TAC THEN
   ASM_REWRITE_TAC[MEM] THEN MESON_TAC[]);;
