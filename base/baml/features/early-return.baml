function first_even(nums: int[]) -> int {
  for (let value in nums) {
    if (value % 2 == 0) {
      return value;
    }
  }
  -1
}

function main() -> void {
  log.info(first_even([1, 3, 8, 10]));
  log.info(first_even([1, 3, 5]));
}
