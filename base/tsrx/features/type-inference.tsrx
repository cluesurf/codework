export function sumDoubled(): number {
  const values = [1, 2, 3]
  const doubled = values.map((value) => value * 2)
  let total = 0
  for (const item of doubled) {
    total += item
  }
  return total
}

console.log(sumDoubled())
