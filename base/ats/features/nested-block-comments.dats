#include "share/atspre_staload.hats"

fun active_value (): int = let
  (* Outer block comment disabling an old calculation:
     (* Inner nested block comment:
        val legacy = 10 + 20
     *)
     val disabled = 99
  *)
in
  42
end

implement main0 () = let
  val result = active_value ()
  val () = assertloc (result = 42)
in
  println! (result)
end
