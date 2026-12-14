export function addPair<T>(left: T, right: T): T {
  return left + right;
}

export function byteSizeOf<T>(): usize {
  return sizeof<T>();
}

assert(addPair<i32>(4, 7) == 11);
assert(byteSizeOf<i32>() == 4);
assert(addPair<f64>(1.5, 3.0) == 4.5);
assert(byteSizeOf<f64>() == 8);
