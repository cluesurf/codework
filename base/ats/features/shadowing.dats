#include "share/atspre_staload.hats"

implement main0 () = let
  val value = "42"
  val value = g0string2int (value)
  val value = value * 2
  val () = assertloc (value = 84)
in
  println! (value)
end
