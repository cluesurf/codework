module Currying

open FStar.Mul

let multiply (a : int) (b : int) : int =
  a * b

let double : int -> int = multiply 2

let verify_currying () : Lemma (double 9 == 18) = ()
