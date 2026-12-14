export function shiftDemo(): Array<u32> {
  const signedValue: i32 = -16;
  const leftShifted: i32 = 3 << 2;
  const arithmeticRight: i32 = signedValue >> 2;
  const logicalRight: u32 = <u32>(signedValue >>> 2);
  assert(leftShifted == 12);
  assert(arithmeticRight == -4);
  return [<u32>leftShifted, logicalRight];
}

const shifted = shiftDemo();
assert(shifted[0] == 12 && shifted[1] == 1073741820);
