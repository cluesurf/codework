def mask_a : u8 = 0b1100
def mask_b : u8 = 0b1010

entry main : (u8, u8, u8, u8) =
  let bit_and = mask_a & mask_b
  let bit_or = mask_a | mask_b
  let bit_xor = mask_a ^ mask_b
  let bit_not = (!mask_a) & 0b1111
  in (bit_and, bit_or, bit_xor, bit_not)
