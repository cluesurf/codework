#include "share/atspre_staload.hats"

fun {a,b,c:t@ype}
middle (triple: @(a, b, c)): b = let
  val @(_, second, _) = triple
in
  second
end

implement main0 () = let
  val num_mid = middle<int, int, int> (@(1, 42, 9))
  val str_mid = middle<string, string, string> (@("a", "b", "c"))
  val () = assertloc (num_mid = 42)
  val () = assertloc (str_mid = "b")
in
  println! (num_mid, ", ", str_mid)
end
