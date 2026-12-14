int readAt(int[] nums, int index) {
  return nums[index];
}

void setup() {
  int[] nums = { 10, 20, 30 };
  println(readAt(nums, 2));
  try {
    readAt(nums, 5);
  } catch (ArrayIndexOutOfBoundsException error) {
    println("out of bounds");
  }
  exit();
}
