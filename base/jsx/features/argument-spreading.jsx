export function sumThree(first, second, third) {
  return first + second + third
}

export const numbers = [4, 5, 6]
export const total = sumThree(...numbers)

export function SpreadSum() {
  return <output>{total}</output>
}
