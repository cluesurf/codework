#include "share/atspre_staload.hats"

implement main0 () = let
  val is_ready: bool = true
  val has_error: bool = false
  val can_proceed = is_ready && not (has_error)
  val blocked = not (is_ready) || has_error
  val comparison = false || (3 > 5)
  // Integers cannot be used directly as booleans in ATS2:
  // val invalid: bool = 1
  val () = assertloc (can_proceed = true)
  val () = assertloc (blocked = false)
  val () = assertloc (comparison = false)
in
  println! (can_proceed, ", ", blocked, ", ", comparison)
end
