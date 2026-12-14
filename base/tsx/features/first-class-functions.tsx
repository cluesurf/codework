const addOne = (value: number): number => value + 1;
const square = (value: number): number => value * value;

export function applyAll(
  operations: ReadonlyArray<(value: number) => number>,
  initial: number,
): number {
  return operations.reduce((current, operation) => operation(current), initial);
}

console.log(applyAll([addOne, square], 3));
