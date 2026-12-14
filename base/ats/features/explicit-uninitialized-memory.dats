#include "share/atspre_staload.hats"
staload UN = "prelude/SATS/unsafe.sats"

implement main0 () = let
  // '@[uint8][4]()' allocates an uninitialized 4-byte stack array with view array_v(uint8?, l, 4).
  var scratch = @[uint8][4] ()
  implement array_initize$init<uint8> (index, slot) =
    slot := $UN.cast{uint8} (sz2i (index) + 1)
  // Transitions array_v(uint8?, l, 4) to initialized array_v(uint8, l, 4) before any read.
  val () = array_initize<uint8> (scratch, i2sz 4)
  val total =
    $UN.cast{int} (scratch.[0]) + $UN.cast{int} (scratch.[1]) +
    $UN.cast{int} (scratch.[2]) + $UN.cast{int} (scratch.[3])
  val () = assertloc (total = 10)
in
  println! (total)
end
