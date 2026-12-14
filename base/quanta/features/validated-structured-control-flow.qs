contract StructuredFlow {
  fn countPositive(values: [i64; 4]) -> u64 {
    let mut total: u64 = 0;
    for i in 0..4 {
      if values[i] > 0 {
        total += 1;
      }
    }
    return total;
  }

  entry verify_flow() {
    // QVM forbids goto and arbitrary cross-jumps into loop interiors
    guard countPositive([-1, 3, 0, 7]) == 2;
  }
}
