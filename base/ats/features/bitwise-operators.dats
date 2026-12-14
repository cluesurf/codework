#include "share/atspre_staload.hats"

implement main0 () = let
  val mask_a: uint = 0xCu // 0b1100 (12)
  val mask_b: uint = 0xAu // 0b1010 (10)
  val bit_and = mask_a land mask_b
  val bit_or = mask_a lor mask_b
  val bit_xor = mask_a lxor mask_b
  val bit_not4 = (lnot mask_a) land 0xFu
  val () = assertloc (bit_and = 8u && bit_or = 14u && bit_xor = 6u && bit_not4 = 3u)
in
  println! (bit_and, ", ", bit_or, ", ", bit_xor, ", ", bit_not4)
end
