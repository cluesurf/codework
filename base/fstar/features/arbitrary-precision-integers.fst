module ArbitraryPrecisionIntegers

open FStar.Mul

let rec factorial (n : nat) : Tot nat (decreases n) =
  if n = 0 then 1
  else n * factorial (n - 1)

let two_to_100 : nat = pow2 100
let fact_30 : nat = factorial 30

let verify_big_ints () : Lemma
  (two_to_100 == 1267650600228229401496703205376 /\
   fact_30 == 265252859812191058636308480000000) = ()
