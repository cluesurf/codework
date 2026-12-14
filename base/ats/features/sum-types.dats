#include "share/atspre_staload.hats"

datatype shape =
  | Circle of (double)
  | Rectangle of (double, double)

fun area (figure: shape): double =
  case+ figure of
  | Circle (radius) => 3.141592653589793 * radius * radius
  | Rectangle (width, height) => width * height

implement main0 () = let
  val circle_area = area (Circle (2.0))
  val rect_area = area (Rectangle (3.0, 4.0))
  val () = assertloc (abs (circle_area - 12.56637) < 0.001)
  val () = assertloc (rect_area = 12.0)
in
  println! (circle_area, ", ", rect_area)
end
