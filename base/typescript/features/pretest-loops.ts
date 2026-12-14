export function halvings(n: number): number {
  let steps = 0
  let current = n
  while (current > 1) {
    current = Math.floor(current / 2)
    steps += 1
  }
  return steps
}

console.log(halvings(16))
console.log(halvings(1))
