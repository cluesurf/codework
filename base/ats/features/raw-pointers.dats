#include "share/atspre_staload.hats"
staload UN = "prelude/SATS/unsafe.sats"

implement main0 () = let
  var count: int = 10
  val raw_ptr = addr@ count
  val () = $UN.ptr0_set<int> (raw_ptr, 25)
  val () = assertloc (count = 25)
in
  println! (count)
end
