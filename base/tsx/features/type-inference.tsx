export function sumDoubled(): number {
  const numbers = [1, 2, 3];
  const doubled = numbers.map((value) => value * 2);
  let total = 0;
  for (const value of doubled) {
    total += value;
  }
  return total;
}

console.log(sumDoubled());
