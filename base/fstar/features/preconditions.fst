module Preconditions

let safe_div (a b : int)
  : Pure int (requires b <> 0) (ensures fun _ -> True) =
  a / b

let guarded_div (a b : int) : option int =
  if b <> 0 then Some (safe_div a b)
  else None

// Calling `safe_div 10 0` without establishing `b <> 0` fails verification.
let verify_div () : Lemma (safe_div 10 2 == 5 /\ guarded_div 10 0 == None) = ()
