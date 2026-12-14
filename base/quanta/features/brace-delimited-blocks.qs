contract Bounds {
  fn clamp(value: i64, low: i64, high: i64) -> i64 {
    if value < low {
      return low;
    } else if value > high {
      return high;
    } else {
      return value;
    }
  }

  entry verify_clamp() {
    guard clamp(-5, 0, 10) == 0;
    guard clamp(14, 0, 10) == 10;
    guard clamp(7, 0, 10) == 7;
  }
}
