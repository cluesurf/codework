module NestedBlockComments

let active_value () : int =
  (* Outer disabled block
     (* Inner disabled expression: 10 + 20 *)
     still inside the outer comment *)
  42

let verify_active () : Lemma (active_value () == 42) = ()
