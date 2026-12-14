module PureFunctions

open FStar.Mul

let square_sum (a b : int) : Tot int =
  a * a + b * b

// Calling `FStar.IO.print_string` or `FStar.ST.alloc` inside a `Tot` function
// is rejected statically as an effect mismatch.
let verify_square_sum () : Lemma (square_sum 3 4 == 25) = ()
