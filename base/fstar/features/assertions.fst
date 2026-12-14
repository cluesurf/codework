module Assertions

let positive_ratio (numerator : int) (denominator : int{denominator > 0}) : int =
  assert (denominator > 0);
  numerator / denominator

// Calling `positive_ratio 10 0` is rejected statically by the assertion/refinement check.

let verify_ratio () : Lemma (positive_ratio 10 2 == 5) = ()
