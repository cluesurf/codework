module DocumentationComments

open FStar.Mul

(** Doubles an integer value.
    @param n The input integer to multiply by two.
    @return Twice the value of [n]. *)
let double (n : int) : int =
  2 * n

let verify_double () : Lemma (double 6 == 12) = ()
