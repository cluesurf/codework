export function sumNonZero(items: readonly number[]): number {
  let total = 0
  for (const item of items) {
    if (item === 0) {
      ;
    } else {
      total += item
    }
  }
  return total
}

console.log(sumNonZero([0, 4, 0, 6]))
console.log(sumNonZero([0, 0]))
