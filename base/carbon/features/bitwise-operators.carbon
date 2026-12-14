library "bitwise_operators";

fn BitwiseDemo() -> (u32, u32, u32, u32) {
  let mask_a: u32 = 0b1100;
  let mask_b: u32 = 0b1010;
  let bit_and: u32 = mask_a & mask_b;
  let bit_or: u32 = mask_a | mask_b;
  let bit_xor: u32 = mask_a ^ mask_b;
  // Carbon uses prefix `^` for bitwise NOT.
  let bit_not_four: u32 = (^mask_a) & 0b1111;
  return (bit_and, bit_or, bit_xor, bit_not_four);
}
