contract EvenFinder {
  fn first_even(nums: [i64; 5]) -> i64 {
    for n in nums {
      if n % 2 == 0 {
        return n;
      }
    }
    return -1;
  }

  entry verify_even() {
    guard first_even([3, 7, 8, 12, 15]) == 8;
    guard first_even([1, 3, 5, 7, 9]) == -1;
  }
}
