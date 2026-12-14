#include "share/atspre_staload.hats"

// Prefix operator modifier 'op' applies infix operators before their operands.
fun compute_scaled (first: int, second: int, factor: int): int =
  op* (op+ (first, second), factor)

implement main0 () = let
  val first_result = compute_scaled (3, 4, 5)
  val second_result = compute_scaled (2, 6, 3)
  val () = assertloc (first_result = 35)
  val () = assertloc (second_result = 24)
in
  println! (first_result, ", ", second_result)
end
