#include "share/atspre_staload.hats"

fun apply_twice (transform: int -<cloref1> int, value: int): int =
  transform (transform (value))

implement main0 () = let
  val added = apply_twice (lam (x) => x + 3, 4)
  val doubled = apply_twice (lam (x) => x * 2, 3)
  val () = assertloc (added = 10)
  val () = assertloc (doubled = 12)
in
  println! (added, ", ", doubled)
end
