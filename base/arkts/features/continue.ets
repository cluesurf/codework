export function sumPositive(items: number[]): number {
  let total: number = 0;
  for (const item of items) {
    if (item < 0) {
      continue;
    }
    total += item;
  }
  return total;
}

console.log(sumPositive([3, -1, 4, -2, 5]));
console.log(sumPositive([-5, -1]));
