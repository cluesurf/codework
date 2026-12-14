module CompileTimeExecution

open FStar.Mul

let rec factorial (n : nat) : Tot nat (decreases n) =
  if n = 0 then 1
  else n * factorial (n - 1)

// `normalize_term` evaluates `factorial 6` at compile time into the constant 720.
inline_for_extraction
let fact_6 : nat = normalize_term (factorial 6)

let verify_fact_6 () : Lemma (fact_6 == 720) = ()
