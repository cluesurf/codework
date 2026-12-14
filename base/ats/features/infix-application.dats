#include "share/atspre_staload.hats"

fun divides (divisor: int, dividend: int): bool =
  (dividend mod divisor = 0)

infixl 50 divides

implement main0 () = let
  val divides_twelve = 3 divides 12
  val misses_twelve = 5 divides 12
  val () = assertloc (divides_twelve = true)
  val () = assertloc (misses_twelve = false)
in
  println! (divides_twelve, ", ", misses_twelve)
end
