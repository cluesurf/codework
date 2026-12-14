#include "share/atspre_staload.hats"

implement main0 () = let
  val pair = @("Ada", 1843)
  val first = pair.0
  val second = pair.1
  val () = assertloc (first = "Ada" && second = 1843)
in
  println! (first, ", ", second)
end
