#use "code.ml";;

let two_def = new_definition `two = Succ (Succ Zero)`;;
let three_def = new_definition `three = Succ (Succ (Succ Zero))`;;

let VERIFY_IDENTITY = prove
  (`add_unary three Zero = three`,
   REWRITE_TAC[ADD_ZERO_RIGHT]);;

let VERIFY_COMMUTATIVITY = prove
  (`add_unary two three = add_unary three two`,
   REWRITE_TAC[ADD_COMMUTATIVITY]);;

let () =
  print_thm ADD_ZERO_RIGHT; print_newline ();
  print_thm ADD_COMMUTATIVITY; print_newline ();
  print_thm VERIFY_COMMUTATIVITY; print_newline ();;
