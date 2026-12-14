export function sum_positive(items: readonly number[]): number {
  let total = 0
  for (const item of items) {
    if (item < 0) {
      continue
    }
    total += item
  }
  return total
}

console.log(sum_positive([3, -1, 4, -2, 5]))
console.log(sum_positive([-5, -1]))
