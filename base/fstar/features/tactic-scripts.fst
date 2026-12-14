module TacticScripts

open FStar.Tactics

let add_zero (n : nat) : Lemma (n + 0 == n) =
  assert (n + 0 == n) by (
    norm [delta; primops];
    smt ()
  )
