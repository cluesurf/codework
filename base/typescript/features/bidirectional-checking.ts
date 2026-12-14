export function applyToTen(transform: (value: number) => number): number {
  return transform(10)
}

const incremented = applyToTen(x => x + 1)
const doubled = applyToTen(x => x * 2)
console.log(incremented, doubled)
