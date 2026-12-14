#include "share/atspre_staload.hats"

fun swap_values (left: &int, right: &int): void = let
  val saved = left
in
  left := right;
  right := saved
end

implement main0 () = let
  var alpha: int = 10
  var beta: int = 25
  val () = swap_values (alpha, beta)
  val () = assertloc (alpha = 25 && beta = 10)
in
  println! (alpha, ", ", beta)
end
