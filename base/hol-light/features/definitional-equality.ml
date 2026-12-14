(* REFL closes alpha-identical terms; NUM_REDUCE_CONV and REWRITE_CONV reduce ground forms. *)
let refl_five = REFL `5`;;

let add_eval =
  TRANS (NUM_REDUCE_CONV `2 + 3`) (REFL `5`);;

let append_eval =
  TRANS (REWRITE_CONV[APPEND] `APPEND [1; 2] [3]`) (REFL `[1; 2; 3]`);;

let add_thm = prove
  (`2 + 3 = 5`,
   CONV_TAC NUM_REDUCE_CONV);;

let append_thm = prove
  (`APPEND [1; 2] [3] = [1; 2; 3]`,
   REWRITE_TAC[APPEND]);;
