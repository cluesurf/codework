module RecursiveBindings

open FStar.Mul

let factorial_of_five () : nat =
  let rec factorial (n : nat) : Tot nat (decreases n) =
    if n = 0 then 1
    else n * factorial (n - 1)
  in
  factorial 5

let verify_factorial () : Lemma (factorial_of_five () == 120) = ()
