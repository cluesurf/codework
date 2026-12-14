fn first_even(nums: [i32; 5]) -> i32 {
  for value in nums {
    if value % 2 == 0 {
      return value;
    }
  }
  return -1;
}

fn main() -> i32 {
  let data: [i32; 5] = [3, 7, 8, 10, 12];
  return first_even(data);
}
