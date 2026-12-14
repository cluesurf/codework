fn main() -> i32 {
  let mut count: i32 = 10;
  let ptr: *mut i32 = &mut count;
  *ptr = 25;
  return count;
}
