export function sumAll(...values: number[]): number {
  let total = 0;
  for (const value of values) {
    total += value;
  }
  return total;
}

console.log(sumAll(1, 2, 3, 4));
console.log(sumAll());
