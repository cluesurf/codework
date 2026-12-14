#include "share/atspre_staload.hats"

// Built-in '+' has precedence 50; 55 binds tighter than '+'.
infixl 55 +++

symintr +++
fun mul_plus_one (left: int, right: int): int = left * right + 1
overload +++ with mul_plus_one

implement main0 () = let
  val first_result = 1 + 2 +++ 3
  val second_result = 2 +++ 3 + 1
  val () = assertloc (first_result = 8)
  val () = assertloc (second_result = 8)
in
  println! (first_result, ", ", second_result)
end
