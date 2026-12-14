#include "share/atspre_staload.hats"

fun compare_pair (pair: @(int, int)): string =
  case+ pair of
  | @(left, right) when left = right => "equal"
  | @(left, right) when left > right => "greater"
  | _ => "less"

implement main0 () = let
  val () = assertloc (compare_pair (@(3, 3)) = "equal")
  val () = assertloc (compare_pair (@(5, 2)) = "greater")
  val () = assertloc (compare_pair (@(1, 4)) = "less")
in
  println! (compare_pair (@(3, 3)), ", ", compare_pair (@(5, 2)), ", ", compare_pair (@(1, 4)))
end
