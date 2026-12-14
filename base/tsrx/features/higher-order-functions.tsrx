export function applyTwice(fn: (n: number) => number, value: number): number {
  return fn(fn(value))
}

console.log(applyTwice((x) => x + 3, 4))
console.log(applyTwice((x) => x * 2, 3))
