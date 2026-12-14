module ImmutabilityDefault

open FStar.ST

let base : int = 10
let next : int = base + 5

let count_to_two () : St int =
  let counter = alloc 0 in
  counter := !counter + 1;
  counter := !counter + 1;
  !counter

let verify_pure () : Lemma (base == 10 /\ next == 15) = ()
