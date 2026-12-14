module HigherOrderFunctions

open FStar.Mul

let apply_twice (step : int -> int) (value : int) : int =
  step (step value)

let verify_higher_order () : Lemma
  (apply_twice (fun x -> x + 3) 4 == 10 /\
   apply_twice (fun x -> x * 2) 3 == 12) = ()
