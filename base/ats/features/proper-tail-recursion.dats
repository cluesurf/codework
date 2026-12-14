#include "share/atspre_staload.hats"

// Self-tail-recursive functions compile into constant-space C loops.
fun sum_to (number: llint, accumulator: llint): llint =
  if number <= 0LL then accumulator
  else sum_to (number - 1LL, accumulator + number)

implement main0 () = let
  val total = sum_to (100000LL, 0LL)
  val () = assertloc (total = 5000050000LL)
in
  println! (total)
end
