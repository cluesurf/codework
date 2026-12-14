library "pretest_loops";

fn Halvings(var value: i32) -> i32 {
  var steps: i32 = 0;
  while (value > 1) {
    value /= 2;
    steps += 1;
  }
  return steps;
}

fn VerifyPretestLoop() -> (i32, i32) {
  return (Halvings(16), Halvings(1));
}
