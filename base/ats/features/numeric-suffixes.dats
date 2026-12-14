#include "share/atspre_staload.hats"
staload UN = "prelude/SATS/unsafe.sats"

// ATS2 inherits C-style literal suffixes (u, LL, f) for unsigned, 64-bit, and float32.
implement main0 () = let
  val small: uint8 = $UN.cast{uint8} (255u)
  val wide: llint = 1000LL
  val ratio: float = 0.5f
  val () = assertloc (sizeof<uint8> = i2sz 1)
  val () = assertloc (sizeof<llint> = i2sz 8)
  val () = assertloc (sizeof<float> = i2sz 4)
in
  println! (g0u2u (small): uint, ", ", wide, ", ", ratio)
end
