#include "share/atspre_staload.hats"
staload UN = "prelude/SATS/unsafe.sats"

implement main0 () = let
  val left_shift = 3 << 2
  val arithmetic_right = ~16 >> 2
  val unsigned_bits: uint32 = $UN.cast{uint32} (~16)
  val logical_right = unsigned_bits >> 2
  val () = assertloc (left_shift = 12)
  val () = assertloc (arithmetic_right = ~4)
  val () = assertloc ($UN.cast{uint} (logical_right) = 1073741820u)
in
  println! (left_shift, ", ", arithmetic_right, ", ", $UN.cast{uint} (logical_right))
end
