export function sumPowersBelow(limit) {
  let total = 0
  for (let x = 1; x < limit; x *= 2) {
    total += x
  }
  return total
}

export const sampleSums = [sumPowersBelow(100), sumPowersBelow(10)]
