contract DivisionGuard {
  fn safe_div(a: i64, b: i64) -> i64
    requires(b != 0)
  {
    return a / b;
  }

  entry verify_guarded(a: i64, b: i64) {
    if b != 0 {
      let q: i64 = safe_div(a, b);
      emit Quotient(q);
    }
    // Unguarded safe_div(a, 0) fails precondition verification
  }

  event Quotient(value: i64);
}
