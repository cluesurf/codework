export function applyTwice(fn: (value: number) => number, value: number): number {
  return fn(fn(value));
}

console.log(applyTwice((x: number): number => x + 3, 4));
console.log(applyTwice((x: number): number => x * 2, 3));
