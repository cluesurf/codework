int first_even(int *nums) {
  foreach (int n in nums) {
    if (n % 2 == 0) {
      return n;
    }
  }
  return -1;
}
