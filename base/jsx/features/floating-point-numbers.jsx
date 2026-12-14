export function circleArea(radius) {
  return 3.141592653589793 * radius * radius
}

export const area = circleArea(2.5)
export const positiveInfinity = 1.0 / 0.0
export const indeterminate = 0.0 / 0.0
export const isNotANumber = Number.isNaN(indeterminate)
