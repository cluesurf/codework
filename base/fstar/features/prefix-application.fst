module PrefixApplication

open FStar.Mul

let compute_scaled (a b c : int) : int =
  ( * ) (( + ) a b) c

let verify_prefix () : Lemma
  (compute_scaled 3 4 5 == 35 /\ compute_scaled 2 6 3 == 24) = ()
