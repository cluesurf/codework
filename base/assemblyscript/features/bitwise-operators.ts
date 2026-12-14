export function inspectMasks(): Array<u32> {
  const maskA: u32 = 0b1100;
  const maskB: u32 = 0b1010;
  const andBits: u32 = maskA & maskB;
  const orBits: u32 = maskA | maskB;
  const xorBits: u32 = maskA ^ maskB;
  const notBits: u32 = (~maskA) & 0b1111;
  return [andBits, orBits, xorBits, notBits];
}

const bits = inspectMasks();
assert(bits[0] == 8 && bits[1] == 14 && bits[2] == 6 && bits[3] == 3);
