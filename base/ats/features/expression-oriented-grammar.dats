#include "share/atspre_staload.hats"

fun parity (number: int): string = let
  val label = if number mod 2 = 0 then "even" else "odd"
in
  label
end

implement main0 () = let
  val even_label = parity (4)
  val odd_label = parity (7)
  val () = assertloc (even_label = "even")
  val () = assertloc (odd_label = "odd")
in
  println! (even_label, ", ", odd_label)
end
