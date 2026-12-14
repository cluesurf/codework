module Postconditions

let abs_val (x : int)
  : Pure int
      (requires True)
      (ensures fun result -> result >= 0 /\ (result == x \/ result == -x)) =
  if x < 0 then -x else x

let verify_abs () : Lemma (abs_val (-7) == 7 /\ abs_val 4 == 4) = ()
