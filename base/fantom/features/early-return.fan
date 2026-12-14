class EarlyReturn {
  static Int firstEven(Int[] nums) {
    for (index := 0; index < nums.size; index++) {
      if (nums[index] % 2 == 0) {
        return nums[index]
      }
    }
    return -1
  }

  static Void main() {
    echo(firstEven([1, 3, 8, 10]))
    echo(firstEven([1, 3, 5]))
  }
}
