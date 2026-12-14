#include "share/atspre_staload.hats"

fun halvings (initial: int): int = let
  var current: int = initial
  var iterations: int = 0
  val () =
    while (current > 1) begin
      current := current / 2;
      iterations := iterations + 1
    end
in
  iterations
end

implement main0 () = let
  val from_sixteen = halvings (16)
  val from_one = halvings (1)
  val () = assertloc (from_sixteen = 4)
  val () = assertloc (from_one = 0)
in
  println! (from_sixteen, ", ", from_one)
end
