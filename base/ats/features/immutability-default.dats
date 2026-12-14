#include "share/atspre_staload.hats"

implement main0 () = let
  val base = 10
  val next = base + 5
  var count: int = 0
  val () = count := count + 1
  val () = count := count + 1
  val () = assertloc (base = 10)
  val () = assertloc (next = 15)
  val () = assertloc (count = 2)
in
  println! (base, ", ", next, ", ", count)
end
