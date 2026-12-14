type NumericOp = (value: number) => number;

function addOne(value: number): number {
  return value + 1;
}

function square(value: number): number {
  return value * value;
}

export function applyAll(operations: NumericOp[], initial: number): number {
  let current: number = initial;
  for (const operation of operations) {
    current = operation(current);
  }
  return current;
}

const pipeline: NumericOp[] = [addOne, square];
console.log(applyAll(pipeline, 3));
