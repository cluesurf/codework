// AssemblyScript fixed-width integer arithmetic wraps modulo 2^bits without trapping.
export function wrappingAdd(left: u8, right: u8): u8 {
  return left + right;
}

export function wrappingSub(left: u8, right: u8): u8 {
  return left - right;
}

assert(wrappingAdd(250, 10) == 4);
assert(wrappingSub(2, 5) == 253);
