export function factorial(n: bigint): bigint {
  let product = 1n
  for (let step = 2n; step <= n; step += 1n) {
    product *= step
  }
  return product
}

export const power = 2n ** 100n
export const factorialThirty = factorial(30n)

console.log(power.toString())
console.log(factorialThirty.toString())
