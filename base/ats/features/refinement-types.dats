#include "share/atspre_staload.hats"

typedef non_zero = [x:int | x != 0] int x

fun divide (numerator: int, denominator: non_zero): int =
  numerator / denominator

implement main0 () = let
  val quotient = divide (20, 4)
  // Calling divide (20, 0) is rejected statically by the constraint solver.
  val () = assertloc (quotient = 5)
in
  println! (quotient)
end
