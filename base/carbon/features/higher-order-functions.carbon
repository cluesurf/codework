library "higher_order_functions";

fn AddThree(value: i32) -> i32 {
  return value + 3;
}

fn Double(value: i32) -> i32 {
  return value * 2;
}

fn ApplyTwice(operation: fn(i32) -> i32, value: i32) -> i32 {
  return operation(operation(value));
}

fn VerifyHigherOrder() -> (i32, i32) {
  return (ApplyTwice(AddThree, 4), ApplyTwice(Double, 3));
}
