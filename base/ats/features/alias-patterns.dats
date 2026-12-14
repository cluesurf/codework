#include "share/atspre_staload.hats"

fun inspect (pair: @(int, int)): @(int, @(int, int)) =
  case+ pair of
  | whole as @(first, second) => @(first + second, whole)

implement main0 () = let
  val @(sum_a, orig_a) = inspect (@(3, 7))
  val @(sum_b, orig_b) = inspect (@(0, 5))
  val () = assertloc (sum_a = 10 && orig_a.0 = 3 && orig_a.1 = 7)
  val () = assertloc (sum_b = 5 && orig_b.0 = 0 && orig_b.1 = 5)
in
  println! (sum_a, ", ", sum_b)
end
