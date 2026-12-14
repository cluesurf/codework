fn main() -> i32 {
  let maskA: u32 = 0b1100;
  let maskB: u32 = 0b1010;
  let andBits: u32 = maskA & maskB;
  let orBits: u32 = maskA | maskB;
  let xorBits: u32 = maskA ^ maskB;
  let notBits: u32 = (~maskA) & 0b1111;
  if andBits == 8 && orBits == 14 && xorBits == 6 && notBits == 3 {
    return 0;
  }
  return 1;
}
