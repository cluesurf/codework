#include "share/atspre_staload.hats"

fun classify_score (score: int): string =
  case+ score of
  | 100 => "perfect"
  | value when value >= 80 && value <= 99 => "strong"
  | value when value >= 60 && value <= 79 => "passing"
  | _ => "retry"

implement main0 () = let
  val () = assertloc (classify_score (100) = "perfect")
  val () = assertloc (classify_score (88) = "strong")
  val () = assertloc (classify_score (65) = "passing")
  val () = assertloc (classify_score (42) = "retry")
in
  println! (classify_score (100), ", ", classify_score (88), ", ", classify_score (65), ", ", classify_score (42))
end
