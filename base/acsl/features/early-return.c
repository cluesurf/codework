/*@ requires n >= 0 && \valid_read(nums + (0 .. n - 1));
  @ assigns \nothing;
  @ ensures \result == -1 || \result % 2 == 0;
  @*/
int first_even(const int *nums, int n) {
  /*@ loop invariant 0 <= i <= n;
    @ loop invariant \forall integer k; 0 <= k < i ==> nums[k] % 2 != 0;
    @ loop assigns i;
    @ loop variant n - i;
    @*/
  for (int i = 0; i < n; i++) {
    if (nums[i] % 2 == 0) {
      return nums[i];
    }
  }
  return -1;
}
