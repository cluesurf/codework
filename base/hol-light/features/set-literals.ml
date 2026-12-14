(* Finite set literals deduplicate repeated elements under INSERT and CARD. *)
let color_INDUCT, color_RECURSION =
  define_type "color = Red | Blue | Green";;

let COLOR_DISTINCT = distinctness "color";;

let tags = new_definition
  `tags = {Red; Blue; Red; Green}`;;

let UNIQUE_TAG_COUNT = prove
  (`CARD tags = 3`,
   REWRITE_TAC[tags; CARD_CLAUSES; FINITE_INSERT; FINITE_EMPTY;
               IN_INSERT; NOT_IN_EMPTY; COLOR_DISTINCT] THEN
   ARITH_TAC);;
