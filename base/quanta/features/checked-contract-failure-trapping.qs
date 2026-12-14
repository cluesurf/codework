contract SafeIndex {
  fn readElement(items: [i64; 3], index: u64) -> i64 {
    guard index < 3;
    return items[index];
  }

  entry verify_trapping() {
    let items: [i64; 3] = [10, 20, 30];
    guard readElement(items, 2) == 30;
    // readElement(items, 5) deterministically traps on guard failure
  }
}
