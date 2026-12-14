#include "share/atspre_staload.hats"

datatype point = Point of (int, int)

implement main0 () = let
  val origin = Point (3, 4)
  val Point (x, y) = origin
  val @(name, score) = @("Ada", 42)
  val () = assertloc (x = 3 && y = 4)
  val () = assertloc (name = "Ada" && score = 42)
in
  println! (x, ", ", y, ", ", name, ", ", score)
end
