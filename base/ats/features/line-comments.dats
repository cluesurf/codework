#include "share/atspre_staload.hats"

// Doubles an integer by multiplying by 2.
fun double_value (number: int): int =
  2 * number // scale input by a factor of two

implement main0 () = let
  val first_out = double_value (6)
  val second_out = double_value (~3)
  val () = assertloc (first_out = 12)
  val () = assertloc (second_out = ~6)
in
  println! (first_out, ", ", second_out)
end
