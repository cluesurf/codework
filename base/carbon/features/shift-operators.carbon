library "shift_operators";

fn ShiftDemo() -> (i32, i32, u32) {
  let left_shifted: i32 = 3 << 2;
  let arithmetic_right: i32 = -16 >> 2;
  // Unsigned `>>` performs logical zero-filling right shift.
  let logical_right: u32 = (-16 as u32) >> 2;
  return (left_shifted, arithmetic_right, logical_right);
}
