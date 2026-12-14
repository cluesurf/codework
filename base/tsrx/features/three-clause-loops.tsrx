export function sum_powers_below(limit: number): number {
  let total = 0
  for (let x = 1; x < limit; x *= 2) {
    total += x
  }
  return total
}

console.log(sum_powers_below(100))
console.log(sum_powers_below(10))
