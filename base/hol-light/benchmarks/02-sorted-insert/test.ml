#use "code.ml";;

let SAMPLE_SORTED = prove
  (`is_sorted [1; 4; 7]`,
   REWRITE_TAC[is_sorted] THEN ARITH_TAC);;

let VERIFY_INSERT_SORTED = prove
  (`is_sorted (insert_sorted 5 [1; 4; 7])`,
   MATCH_MP_TAC INSERT_PRESERVES_SORTED THEN ACCEPT_TAC SAMPLE_SORTED);;

let VERIFY_INSERT_VALUE = prove
  (`insert_sorted 5 [1; 4; 7] = [1; 4; 5; 7]`,
   REWRITE_TAC[insert_sorted] THEN ARITH_TAC);;

let VERIFY_INSERT_MEMBER = prove
  (`MEM 5 (insert_sorted 5 [1; 4; 7])`,
   REWRITE_TAC[INSERT_MEMBERSHIP]);;

let () =
  print_thm INSERT_PRESERVES_SORTED; print_newline ();
  print_thm INSERT_MEMBERSHIP; print_newline ();
  print_thm VERIFY_INSERT_VALUE; print_newline ();;
