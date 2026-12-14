export function readAt(numbers: Array<i32>, index: i32): i32 {
  return numbers[index];
}

const values: Array<i32> = [10, 20, 30];
assert(readAt(values, 2) == 30);
// readAt(values, 5) traps at runtime with an out-of-bounds assertion.
