export function circleArea(radius: number): number {
  return 3.141592653589793 * radius * radius
}

const overflow = 1.0 / 0.0
const indeterminate = 0.0 / 0.0

console.log(circleArea(2.5))
console.log(overflow, Number.isNaN(indeterminate), indeterminate !== indeterminate)
