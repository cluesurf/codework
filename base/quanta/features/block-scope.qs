contract ScopeDemo {
  fn shadowDemo() -> (i64, i64) {
    let total: i64 = 10;
    let mut innerTotal: i64 = 0;
    {
      let total: i64 = 25;
      innerTotal = total;
    }
    return (innerTotal, total);
  }

  entry verify_scope() {
    let (inner, outer) = shadowDemo();
    guard inner == 25;
    guard outer == 10;
  }
}
