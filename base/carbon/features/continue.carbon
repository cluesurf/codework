library "continue";

fn SumPositive(items: array(i32, 5)) -> i32 {
  var total: i32 = 0;
  for (item: i32 in items) {
    if (item < 0) {
      continue;
    }
    total += item;
  }
  return total;
}

fn VerifyContinue() -> i32 {
  return SumPositive((3, -1, 4, -2, 5));
}
