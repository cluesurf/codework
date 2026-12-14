int firstEven(int[] nums) {
  for (int value : nums) {
    if (value % 2 == 0) {
      return value;
    }
  }
  return -1;
}
