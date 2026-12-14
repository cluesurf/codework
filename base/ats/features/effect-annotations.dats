#include "share/atspre_staload.hats"

exception DivByZero of ()

// ':<!exn>' declares that divide_safe may raise an exception.
fun divide_safe (left: int, right: int):<!exn> int =
  if right = 0 then $raise (DivByZero ()) else left / right

// ':<>' declares an empty effect set (pure and terminating).
// Calling divide_safe inside add_exact is rejected at compile time.
fun add_exact (left: int, right: int):<> int =
  left + right

implement main0 () = let
  val quotient = divide_safe (10, 2)
  val sum = add_exact (3, 4)
  val () = assertloc (quotient = 5)
  val () = assertloc (sum = 7)
in
  println! (quotient, ", ", sum)
end
