export function firstEven(numbers: Array<i32>): i32 {
  for (let index: i32 = 0; index < numbers.length; index++) {
    const candidate: i32 = numbers[index];
    if (candidate % 2 == 0) {
      return candidate;
    }
  }
  return -1;
}

assert(firstEven([1, 3, 8, 10]) == 8);
assert(firstEven([1, 3, 5]) == -1);
