fn circleArea(radius: f64) -> f64 {
  return 3.141592653589793 * radius * radius;
}

fn main() -> i32 {
  let area: f64 = circleArea(2.5);
  let infVal: f64 = 1.0 / 0.0;
  let nanVal: f64 = 0.0 / 0.0;
  let nanDistinct: bool = nanVal != nanVal;
  if area > 19.63 && infVal > area && nanDistinct {
    return 0;
  }
  return 1;
}
