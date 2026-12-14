#include "share/atspre_staload.hats"

typedef point_2d = @(double, double)

fun manhattan (point: point_2d): double =
  abs (point.0) + abs (point.1)

implement main0 () = let
  val distance = manhattan (@(3.0, 4.0))
  val () = assertloc (distance = 7.0)
in
  println! (distance)
end
