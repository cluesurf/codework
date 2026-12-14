function readAt(nums : int[], index : int) : int {
  return nums[index]
}

var nums = new int[] {10, 20, 30}
print(readAt(nums, 2))
try {
  print(readAt(nums, 5))
} catch (error : ArrayIndexOutOfBoundsException) {
  print("Bounds error: ${error.Message}")
}
