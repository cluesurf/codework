#include "share/atspre_staload.hats"

fun abs_val {x:int} (value: int x): [r:nat | r == x || r == ~x] int r =
  if value >= 0 then value else ~value

implement main0 () = let
  val from_neg = abs_val (~7)
  val from_pos = abs_val (4)
  val () = assertloc (from_neg = 7 && from_pos = 4)
in
  println! (from_neg, ", ", from_pos)
end
