module BooleanValues

let is_ready : bool = true
let has_error : bool = false

let can_proceed : bool = is_ready && not has_error
let blocked : bool = not is_ready || has_error
let compared : bool = false || (3 > 5)

// Integers are distinct from booleans: `if 1 then true else false` fails to typecheck.
let verify_booleans () : Lemma
  (can_proceed == true /\ blocked == false /\ compared == false) = ()
