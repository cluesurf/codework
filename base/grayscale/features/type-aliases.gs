type Point2D = (f64, f64);

fn manhattan(p: Point2D) -> f64 {
  return p.0 + p.1;
}

fn main() -> i32 {
  let raw: (f64, f64) = (3.0, 4.0);
  let dist: f64 = manhattan(raw);
  if dist == 7.0 {
    return 0;
  }
  return 1;
}
