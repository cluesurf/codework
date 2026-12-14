export function firstEven(nums) {
  for (const value of nums) {
    if (value % 2 === 0) {
      return value
    }
  }
  return -1
}

export const sampleResults = [firstEven([1, 3, 8, 10]), firstEven([1, 3, 5])]
