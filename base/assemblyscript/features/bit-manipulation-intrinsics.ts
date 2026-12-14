export function inspectBits(value: u32): Array<u32> {
  const ones: u32 = popcnt<u32>(value);
  const leadingZeros: u32 = clz<u32>(value);
  const rotated: u32 = rotl<u32>(value, 4);
  return [ones, leadingZeros, rotated];
}

const metrics = inspectBits(0x000000F5);
assert(metrics[0] == 6);
assert(metrics[1] == 24);
assert(metrics[2] == 0x00000F50);
