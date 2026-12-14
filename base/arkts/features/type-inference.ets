export function sumDoubled(): number {
  const numbers = [1, 2, 3];
  const doubled = numbers.map((value) => value * 2);
  let total = 0;
  for (const item of doubled) {
    total += item;
  }
  return total;
}

console.log(sumDoubled());
