fn clamp(value: i32, low: i32, high: i32) -> i32 {
  if value < low {
    return low;
  }
  if value > high {
    return high;
  }
  return value;
}

fn main() -> i32 {
  return clamp(42, 0, 10);
}
