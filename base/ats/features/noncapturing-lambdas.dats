#include "share/atspre_staload.hats"

implement main0 () = let
  val bonus: int = 5
  // '=<fun0>' denotes a plain noncapturing C function pointer with zero closure environment.
  val double_value: int -<fun0> int = lam (value: int): int =<fun0> value * 2
  // Referencing local 'bonus' inside a <fun0> lambda is rejected at compile time:
  // val bad: int -<fun0> int = lam (value: int): int =<fun0> value + bonus
  val result = double_value (7)
  val () = assertloc (bonus = 5)
  val () = assertloc (result = 14)
in
  println! (result)
end
