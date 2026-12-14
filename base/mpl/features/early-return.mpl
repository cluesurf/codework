fn first_even(nums: &[Int]) -> Int {
  for value in nums {
    if value % 2 == 0 {
      return value;
    }
  }
  return -1;
}

let found = first_even(&[3, 7, 8, 10]); // 8
let missing = first_even(&[1, 3, 5]);   // -1
