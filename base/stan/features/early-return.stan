functions {
  int first_even(array[] int nums) {
    for (i in 1:size(nums)) {
      if (nums[i] % 2 == 0) {
        return nums[i];
      }
    }
    return -1;
  }
}

generated quantities {
  array[4] int with_even = {1, 3, 8, 10};
  array[3] int all_odd = {1, 3, 5};
  int found = first_even(with_even);  // 8
  int missing = first_even(all_odd);  // -1
}
