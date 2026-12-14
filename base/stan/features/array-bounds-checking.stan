functions {
  int read_at(array[] int nums, int index) {
    return nums[index];
  }
}

transformed data {
  array[3] int nums = {10, 20, 30};
  // Stan uses 1-based indexing and checks array bounds at runtime.
  int valid_value = read_at(nums, 3); // 30
  // Calling read_at(nums, 5) raises a runtime index-out-of-bounds error.
}
