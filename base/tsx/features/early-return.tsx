export function firstEven(numbers: readonly number[]): number {
  for (const value of numbers) {
    if (value % 2 === 0) {
      return value;
    }
  }
  return -1;
}

console.log(firstEven([1, 3, 8, 10]));
console.log(firstEven([1, 3, 5]));
