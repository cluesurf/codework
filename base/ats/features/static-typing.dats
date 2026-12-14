#include "share/atspre_staload.hats"

fun line_total (unit_price: int, quantity: int): int =
  unit_price * quantity

implement main0 () = let
  val total = line_total (15, 3)
  // Passing a string where int is expected is rejected at compile time:
  // val bad = line_total ("15", 3)
  val () = assertloc (total = 45)
in
  println! (total)
end
