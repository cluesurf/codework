#include "share/atspre_staload.hats"

macdef unless (condition, body) =
  if not (condition) then (body)

implement main0 () = let
  var total: int = 0
  val () = unless (false, total := 99)
  val () = unless (true, total := 0)
  val () = assertloc (total = 99)
in
  println! (total)
end
