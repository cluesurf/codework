export function circleArea(radius: number): number {
  return 3.141592653589793 * radius * radius
}

const area = circleArea(2.5)
const inf = 1.0 / 0.0
const nanVal = 0.0 / 0.0

console.log(area)
console.log(inf, Number.isNaN(nanVal), nanVal !== nanVal)
