(* new_recursive_definition checks structural recursion over list_RECURSION in the kernel. *)
let list_length = new_recursive_definition list_RECURSION
  `(list_length ([]:'a list) = 0) /\
   (!h t. list_length (CONS h t) = SUC (list_length t))`;;

let LIST_LENGTH_SAMPLE = prove
  (`list_length [1; 2; 3] = 3`,
   REWRITE_TAC[list_length] THEN ARITH_TAC);;
