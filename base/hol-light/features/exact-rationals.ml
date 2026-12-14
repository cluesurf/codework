(* REAL_RAT_REDUCE_CONV performs exact reduced rational arithmetic in the kernel. *)
let sum_thm = REAL_RAT_REDUCE_CONV `&1 / &3 + &1 / &6`;;
let prod_thm = REAL_RAT_REDUCE_CONV `(&2 / &3) * (&9 / &4)`;;

let RAT_SUM = prove
  (`&1 / &3 + &1 / &6 = &1 / &2`,
   CONV_TAC REAL_RAT_REDUCE_CONV);;

let RAT_PRODUCT = prove
  (`(&2 / &3) * (&9 / &4) = &3 / &2`,
   CONV_TAC REAL_RAT_REDUCE_CONV);;
