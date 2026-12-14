library "brace_delimited_blocks";

fn Clamp(value: i32, low: i32, high: i32) -> i32 {
  if (value < low) {
    return low;
  } else if (value > high) {
    return high;
  } else {
    return value;
  }
}

fn VerifyClamp() -> (i32, i32, i32) {
  return (Clamp(15, 0, 10), Clamp(-3, 0, 10), Clamp(7, 0, 10));
}
