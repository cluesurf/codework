export function applyToTen(operation: (value: number) => number): number {
  return operation(10);
}

// Parameter `x` checks inward against `number`, while return type synthesizes outward.
export const eleven = applyToTen((x) => x + 1);
export const twenty = applyToTen((x) => x * 2);

console.log(eleven, twenty);
