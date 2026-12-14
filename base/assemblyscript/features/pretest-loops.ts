export function halvings(value: i32): i32 {
  let current: i32 = value;
  let steps: i32 = 0;
  while (current > 1) {
    current = current / 2;
    steps += 1;
  }
  return steps;
}

assert(halvings(16) == 4);
assert(halvings(1) == 0);
