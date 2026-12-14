contract InferenceDemo {
  entry sum_doubled() {
    let items: [i64; 3] = [1, 2, 3];
    let mut total = 0;
    for value in items {
      let doubled = value * 2;
      total += doubled;
    }
    guard total == 12;
    emit SumComputed(total);
  }

  event SumComputed(total: i64);
}
