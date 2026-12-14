#include "share/atspre_staload.hats"

fun record_ping (): void = ()

fun verify_unit (): bool = let
  val done: void = record_ping ()
in
  case+ done of
  | () => true
end

implement main0 () = let
  val verified = verify_unit ()
  val () = assertloc (verified = true)
in
  println! (verified)
end
