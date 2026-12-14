export function first_even(nums: readonly number[]): number {
  for (const value of nums) {
    if (value % 2 === 0) {
      return value
    }
  }
  return -1
}

console.log(first_even([1, 3, 8, 10]))
console.log(first_even([1, 3, 5]))
