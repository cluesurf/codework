fn main() -> i32 {
  let left: i32 = 3 << 2;
  let arithRight: i32 = -16 >> 2;
  let rawBits: u32 = (-16) as u32;
  let logicalRight: u32 = rawBits >> 2;
  if left == 12 && arithRight == -4 && logicalRight == 1073741820 {
    return 0;
  }
  return 1;
}
