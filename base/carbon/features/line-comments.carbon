library "line_comments";

// Doubles an integer input and returns the result.
fn DoubleValue(value: i32) -> i32 {
  return 2 * value; // multiply input by 2
}

fn VerifyDouble() -> (i32, i32) {
  return (DoubleValue(6), DoubleValue(-3));
}
