#include "share/atspre_staload.hats"

fun make_adder (step: int): int -<cloref1> int =
  lam (value: int): int =<cloref1> value + step

implement main0 () = let
  val add_five = make_adder (5)
  val first = add_five (7)
  val second = make_adder (10) (3)
  val () = assertloc (first = 12)
  val () = assertloc (second = 13)
in
  println! (first, ", ", second)
end
