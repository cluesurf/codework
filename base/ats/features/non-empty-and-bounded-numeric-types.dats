#include "share/atspre_staload.hats"

typedef percentage = [p:int | 0 <= p && p <= 100] int (p)

fun scale_score (score: percentage): int = score

implement main0 () = let
  val valid = scale_score (75)
  // Out-of-range literals fail static constraint solving at compile time:
  // val invalid = scale_score (120)
  val () = assertloc (valid = 75)
in
  println! (valid)
end
