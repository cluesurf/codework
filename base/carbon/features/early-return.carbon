library "early_return";

fn FirstEven(numbers: array(i32, 4)) -> i32 {
  for (number: i32 in numbers) {
    if (number % 2 == 0) {
      return number;
    }
  }
  return -1;
}

fn VerifyEarlyReturn() -> (i32, i32) {
  return (FirstEven((1, 3, 8, 10)), FirstEven((1, 3, 5, 7)));
}
