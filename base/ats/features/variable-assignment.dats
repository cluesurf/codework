#include "share/atspre_staload.hats"

fun run_score (): int = let
  var score: int = 10
  val () = score := score + 15
  val () = assertloc (score = 25)
  val () = score := 40
in
  score
end

implement main0 () = let
  val final_score = run_score ()
  val () = assertloc (final_score = 40)
in
  println! (final_score)
end
