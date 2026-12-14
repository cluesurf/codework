fn positiveRatio(numerator: f64, denominator: f64) -> f64 {
  assert(denominator > 0.0);
  return numerator / denominator;
}

fn main() -> i32 {
  let ratio: f64 = positiveRatio(9.0, 3.0);
  if ratio == 3.0 {
    return 0;
  }
  return 1;
}
