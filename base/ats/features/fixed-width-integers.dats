#include "share/atspre_staload.hats"
staload UN = "prelude/SATS/unsafe.sats"

implement main0 () = let
  val small: int8 = $UN.cast{int8} (127)
  val port: uint16 = $UN.cast{uint16} (65535u)
  val counter: int64 = $UN.cast{int64} (1000000000000LL)
  val () = assertloc (sizeof<int8> = i2sz 1)
  val () = assertloc (sizeof<uint16> = i2sz 2)
  val () = assertloc (sizeof<int64> = i2sz 8)
  val () = assertloc ($UN.cast{int} (small) = 127)
  val () = assertloc ($UN.cast{uint} (port) = 65535u)
  val () = assertloc ($UN.cast{llint} (counter) = 1000000000000LL)
in
  println! ("sizes: ", sizeof<int8>, ", ", sizeof<uint16>, ", ", sizeof<int64>)
end
