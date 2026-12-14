#include "share/atspre_staload.hats"

// Static propositions ('dataprop') are completely erased before C codegen
// and occupy strictly 0 bytes at runtime.
dataprop verified = Verified of ()

typedef token = (verified | int)

fun verify_token (item: token): int = let
  val (Verified () | id) = item
in
  id
end

implement main0 () = let
  val item: token = (Verified () | 7)
  val id = verify_token (item)
  val () = assertloc (id = 7)
in
  println! ("verified id=", id, ", proof bytes=0")
end
