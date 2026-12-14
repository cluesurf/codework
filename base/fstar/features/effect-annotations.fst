module EffectAnnotations

open FStar.Exn

exception DivByZero

let add_exact (a b : int) : Tot int =
  a + b

let divide_safe (a b : int) : Exn int (requires True) (ensures fun _ -> True) =
  if b = 0 then raise DivByZero
  else a / b

// Calling `divide_safe` inside a `Tot` function is rejected statically by F*'s effect checker.
let verify_pure_add () : Lemma (add_exact 3 4 == 7) = ()
