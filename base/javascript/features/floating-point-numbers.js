function circleArea(radius) {
  return Math.PI * radius * radius
}

const overflow = 1.0 / 0.0
const indeterminate = 0.0 / 0.0

console.log(circleArea(2.5))
console.log(overflow)
console.log(Number.isNaN(indeterminate), indeterminate !== indeterminate)
