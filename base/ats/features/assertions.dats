#include "share/atspre_staload.hats"

fun positive_ratio (numerator: int, denominator: int): int = let
  val () = assertloc (denominator > 0)
in
  numerator / denominator
end

implement main0 () = let
  val quotient = positive_ratio (10, 2)
  val () = assertloc (quotient = 5)
in
  println! (quotient)
end
