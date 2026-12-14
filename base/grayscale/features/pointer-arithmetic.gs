fn main() -> i32 {
  let values: [i32; 4] = [10, 20, 30, 40];
  let ptr: *i32 = &values[0];
  let third: i32 = *(ptr + 2);
  let diff: i32 = ((ptr + 3) - ptr) as i32;
  // third is 30 and diff is 3 elements
  return third + diff;
}
