extern "C" {
  fn hypot(x: f64, y: f64) -> f64;
}

fn main() -> i32 {
  // Direct native call to libm hypot with zero marshaling wrappers.
  let h: f64 = hypot(3.0, 4.0);
  if h == 5.0 {
    return 0;
  }
  return 1;
}
