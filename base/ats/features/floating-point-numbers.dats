#include "share/atspre_staload.hats"

fun circle_area (radius: double): double =
  3.141592653589793 * radius * radius

implement main0 () = let
  val area = circle_area (2.5)
  val positive_inf = 1.0 / 0.0
  val not_a_number = 0.0 / 0.0
  val is_nan = (not_a_number != not_a_number)
  val () = assertloc (abs (area - 19.634954084936208) < 1e-12)
  val () = assertloc (positive_inf > 1e300)
  val () = assertloc (is_nan = true)
in
  println! (area, ", ", positive_inf, ", ", is_nan)
end
