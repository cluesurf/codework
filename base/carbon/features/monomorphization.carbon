library "monomorphization";

fn AddPair[template T:! type](left: T, right: T) -> T {
  return left + right;
}

fn VerifyMonomorphization() -> (i32, f64) {
  // Each template instantiation compiles to specialized native machine code.
  let integer_sum: i32 = AddPair(4 as i32, 7 as i32);
  let float_sum: f64 = AddPair(1.5 as f64, 3.0 as f64);
  return (integer_sum, float_sum);
}
