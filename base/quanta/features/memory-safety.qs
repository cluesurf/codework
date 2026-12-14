contract BorrowedSum {
  fn sumSlice(values: &[i64]) -> i64 {
    let mut total: i64 = 0;
    for item in values {
      total += item;
    }
    return total;
  }

  entry run_borrow() {
    let mut scores: [i64; 3] = [4, 5, 6];
    let before: i64 = sumSlice(&scores);
    scores[0] = 10;
    let after: i64 = sumSlice(&scores);
    guard before == 15;
    guard after == 21;
  }
}
