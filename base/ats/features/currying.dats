#include "share/atspre_staload.hats"

fun multiply (left: int) (right: int):<cloref1> int =
  left * right

implement main0 () = let
  val double = multiply (2)
  val result = double (9)
  val () = assertloc (result = 18)
in
  println! (result)
end
