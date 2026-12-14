#include "share/atspre_staload.hats"

// Lexicographic termination metric '.<m, n>.' proves Ackermann terminates statically.
fun ack {m,n:nat} .<m, n>. (m: int m, n: int n): Nat =
  if m = 0 then n + 1
  else if n = 0 then ack (m - 1, 1)
  else ack (m - 1, ack (m, n - 1))

implement main0 () = let
  val result = ack (2, 3)
  val () = assertloc (result = 9)
in
  println! (result)
end
