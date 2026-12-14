(* Leaving an unbound variable `hole` lets HOL Light infer its required type in context. *)
let apply_twice_skeleton =
  `\(f:int->int) (x:int). f hole : int`;;

let hole_var = hd (frees apply_twice_skeleton);;
let expected_hole_type = type_of hole_var;;

let apply_twice = new_definition
  `apply_twice (f:int->int) (x:int) = f (f x)`;;

let APPLY_TWICE_CHECK = prove
  (`apply_twice (\n. n + &3) (&4) = &10`,
   REWRITE_TAC[apply_twice] THEN INT_ARITH_TAC);;
