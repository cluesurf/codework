library "first_class_functions";

fn AddOne(value: i32) -> i32 {
  return value + 1;
}

fn Square(value: i32) -> i32 {
  return value * value;
}

fn ApplyAll(operations: array(fn(i32) -> i32, 2), initial: i32) -> i32 {
  var result: i32 = initial;
  for (operation: fn(i32) -> i32 in operations) {
    result = operation(result);
  }
  return result;
}

fn VerifyFirstClass() -> i32 {
  let pipeline: array(fn(i32) -> i32, 2) = (AddOne, Square);
  return ApplyAll(pipeline, 3);
}
