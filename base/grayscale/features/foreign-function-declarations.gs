extern "C" {
  fn abs(value: i32) -> i32;
}

fn main() -> i32 {
  let a: i32 = abs(-42);
  let b: i32 = abs(17);
  if a == 42 && b == 17 {
    return 0;
  }
  return 1;
}
