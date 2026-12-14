export function applyTwice(
  operation: (value: number) => number,
  value: number,
): number {
  return operation(operation(value));
}

console.log(applyTwice((x) => x + 3, 4));
console.log(applyTwice((x) => x * 2, 3));
