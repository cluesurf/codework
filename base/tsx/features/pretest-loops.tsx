export function halvings(n: number): number {
  let current = n;
  let steps = 0;
  while (current > 1) {
    current = Math.floor(current / 2);
    steps += 1;
  }
  return steps;
}

console.log(halvings(16));
console.log(halvings(1));
