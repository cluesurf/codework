export function applyTwice(operation: (value: i32) => i32, value: i32): i32 {
  return operation(operation(value));
}

const added: i32 = applyTwice((value: i32): i32 => value + 3, 4);
const doubled: i32 = applyTwice((value: i32): i32 => value * 2, 3);
assert(added == 10);
assert(doubled == 12);
