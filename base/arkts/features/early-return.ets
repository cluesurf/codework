export function firstEven(nums: number[]): number {
  for (const value of nums) {
    if (value % 2 === 0) {
      return value;
    }
  }
  return -1;
}

console.log(firstEven([1, 3, 8, 10]));
console.log(firstEven([1, 3, 5]));
