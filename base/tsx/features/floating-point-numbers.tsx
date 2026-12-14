export function circleArea(radius: number): number {
  return 3.141592653589793 * radius * radius;
}

export const positiveInfinity = 1.0 / 0.0;
export const indeterminate = 0.0 / 0.0;

console.log(circleArea(2.5));
console.log(positiveInfinity, Number.isNaN(indeterminate), indeterminate !== indeterminate);
