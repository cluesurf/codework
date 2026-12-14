#include "share/atspre_staload.hats"

fun classify (temperature: int): string = let
  val tier =
    if temperature >= 30 then "hot"
    else if temperature >= 15 then "mild"
    else "cold"
in
  tier
end

implement main0 () = let
  val hot = classify (32)
  val mild = classify (20)
  val cold = classify (5)
  val () = assertloc (hot = "hot")
  val () = assertloc (mild = "mild")
  val () = assertloc (cold = "cold")
in
  println! (hot, ", ", mild, ", ", cold)
end
