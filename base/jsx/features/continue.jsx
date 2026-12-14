export function sumPositive(items) {
  let total = 0
  for (const item of items) {
    if (item < 0) {
      continue
    }
    total += item
  }
  return total
}

export const positiveTotal = sumPositive([3, -1, 4, -2, 5])
