type Step = (n: number) => number

const addOne: Step = (n) => n + 1
const square: Step = (n) => n * n

export function applyAll(steps: readonly Step[], start: number): number {
  let current = start
  for (const step of steps) {
    current = step(current)
  }
  return current
}

console.log(applyAll([addOne, square], 3))
