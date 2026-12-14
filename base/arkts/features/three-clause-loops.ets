export function sumPowersBelow(limit: number): number {
  let total: number = 0;
  for (let x: number = 1; x < limit; x *= 2) {
    total += x;
  }
  return total;
}

console.log(sumPowersBelow(100));
console.log(sumPowersBelow(10));
