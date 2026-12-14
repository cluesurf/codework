#include "share/atspre_staload.hats"

implement main0 () = let
  val factorial =
    fix self (number: int): int =>
      if number <= 1 then 1 else number * self (number - 1)
  val five = factorial (5)
  val zero = factorial (0)
  val () = assertloc (five = 120)
  val () = assertloc (zero = 1)
in
  println! (five, ", ", zero)
end
