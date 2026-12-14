library "blank_discard_identifier";

fn SecondValue[T:! type, U:! type](pair: (T, U)) -> U {
  let (_: T, second: U) = pair;
  return second;
}

fn VerifyDiscard() -> (i32, String) {
  return (SecondValue((10, 42)), SecondValue(("skip", "keep")));
}
