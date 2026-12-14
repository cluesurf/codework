OPENQASM 3.0;

def readAt(readonly array[int[32], 3] nums, int[32] index) -> int[32] {
  return nums[index];
}

array[int[32], 3] nums = {10, 20, 30};
int[32] valid = readAt(nums, 2);
// Out-of-bounds readAt(nums, 5) raises a runtime bounds check error.
