#include "share/atspre_staload.hats"

datatype shape =
  | Circle of (double)
  | Rect of (double, double)

fun area (figure: shape): double =
  case+ figure of
  | Circle (radius) => 3.141592653589793 * radius * radius
  | Rect (width, height) => width * height

implement main0 () = let
  val rect_area = area (Rect (3.0, 4.0))
  val circle_area = area (Circle (2.0))
  val () = assertloc (rect_area = 12.0)
  val () = assertloc (abs (circle_area - 12.566) < 0.001)
in
  println! (rect_area, ", ", circle_area)
end
