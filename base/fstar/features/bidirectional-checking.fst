module BidirectionalChecking

open FStar.Mul

let apply_to_ten (step : int -> int) : int =
  step 10

// Expected parameter type `int -> int` flows inward to infer `x : int`.
let incremented = apply_to_ten (fun x -> x + 1)
let doubled = apply_to_ten (fun x -> x * 2)

let verify_bidirectional () : Lemma (incremented == 11 /\ doubled == 20) = ()
