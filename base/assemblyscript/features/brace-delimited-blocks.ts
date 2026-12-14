export function clamp(value: i32, low: i32, high: i32): i32 {
  if (value < low) {
    return low;
  }
  if (value > high) {
    return high;
  }
  return value;
}

assert(clamp(15, 0, 10) == 10);
assert(clamp(-3, 0, 10) == 0);
assert(clamp(7, 0, 10) == 7);
