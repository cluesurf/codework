export const small: i8 = 127;
export const port: u16 = 65535;
export const counter: i64 = 1_000_000_000_000;

export function byteSizes(): Array<usize> {
  return [sizeof<i8>(), sizeof<u16>(), sizeof<i64>()];
}

const sizes = byteSizes();
assert(sizes[0] == 1 && small == i8.MAX_VALUE);
assert(sizes[1] == 2 && port == u16.MAX_VALUE);
assert(sizes[2] == 8 && counter == 1000000000000);
