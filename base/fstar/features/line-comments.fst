module LineComments

open FStar.Mul

// Multiply an integer input by two.
let double_value (n : int) : int =
  2 * n // scale input by 2

let verify_double_value () : Lemma
  (double_value 6 == 12 /\ double_value (-3) == -6) = ()
