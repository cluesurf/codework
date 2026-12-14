type UnaryOp = (value: i32) => i32;

function addOne(value: i32): i32 {
  return value + 1;
}

function square(value: i32): i32 {
  return value * value;
}

export function applyAll(operations: Array<UnaryOp>, initial: i32): i32 {
  let current: i32 = initial;
  for (let index: i32 = 0; index < operations.length; index++) {
    current = operations[index](current);
  }
  return current;
}

const pipeline: Array<UnaryOp> = [addOne, square];
assert(applyAll(pipeline, 3) == 16);
