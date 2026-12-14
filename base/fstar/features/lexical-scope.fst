module LexicalScope

let base : int = 10

let add_base (x : int) : int =
  x + base

let call_with_local_base () : int =
  let base = 100 in
  add_base 5

let verify_lexical_scope () : Lemma (call_with_local_base () == 15) = ()
