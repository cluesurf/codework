// Doubles an integer using a single arithmetic operation.
export function doubleValue(value: i32): i32 {
  return value * 2; // Multiply the input by 2 and return it.
}

assert(doubleValue(6) == 12);
assert(doubleValue(-3) == -6);
