library "numeric_suffixes";

// Carbon fixes literal types directly at the literal site with `as <type>`.
fn NumericTypes() -> (u8, i64, f32) {
  let small: auto = 255 as u8;
  let wide: auto = 1000 as i64;
  let ratio: auto = 0.5 as f32;
  return (small, wide, ratio);
}
