module FunctionComposition

open FStar.Mul

let compose (#a #b #c : Type) (f : b -> c) (g : a -> b) (x : a) : c =
  f (g x)

let increment (x : int) : int = x + 1
let square (x : int) : int = x * x

let square_after_increment : int -> int = compose square increment

let verify_composition () : Lemma (square_after_increment 4 == 25) = ()
