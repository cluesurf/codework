export function factorial(n) {
  let result = 1n
  for (let current = 2n; current <= n; current += 1n) {
    result *= current
  }
  return result
}

export const twoToHundred = 2n ** 100n
export const factorialThirty = factorial(30n)
