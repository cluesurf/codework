export function circleArea(radius: number): number {
  return 3.141592653589793 * radius * radius;
}

const area: number = circleArea(2.5);
const positiveInfinity: number = 1.0 / 0.0;
const indeterminate: number = 0.0 / 0.0;

console.log(area);
console.log(positiveInfinity);
console.log(Number.isNaN(indeterminate), indeterminate !== indeterminate);
