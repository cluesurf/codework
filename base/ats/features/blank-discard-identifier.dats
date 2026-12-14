#include "share/atspre_staload.hats"

fun {a,b:t@ype}
second_value (pair: @(a, b)): b = let
  val @(_, second) = pair
in
  second
end

implement main0 () = let
  val numeric = second_value<int, int> (@(10, 42))
  val textual = second_value<string, string> (@("skip", "keep"))
  val () = assertloc (numeric = 42)
  val () = assertloc (textual = "keep")
in
  println! (numeric, ", ", textual)
end
