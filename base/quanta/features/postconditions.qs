contract AbsoluteValue {
  fn abs_val(x: i64) -> i64
    ensures(result >= 0 && (result == x || result == -x))
  {
    if x < 0 {
      return -x;
    }
    return x;
  }

  entry verify_abs() {
    guard abs_val(-9) == 9;
    guard abs_val(4) == 4;
  }
}
