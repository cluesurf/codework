contract BoundsCheckedArray {
  fn readAt(nums: [i64; 3], index: u64) -> i64 {
    guard index < nums.len();
    return nums[index];
  }

  entry verify_bounds() {
    let nums: [i64; 3] = [10, 20, 30];
    guard readAt(nums, 2) == 30;
    // readAt(nums, 5) deterministically traps out-of-bounds
  }
}
