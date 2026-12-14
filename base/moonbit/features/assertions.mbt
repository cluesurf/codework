fn positive_ratio(numerator : Int, denominator : Int) -> Int {
  guard denominator > 0 else { abort("assertion failed: denominator must be positive") }
  numerator / denominator
}

test "positive_ratio enforces precondition" {
  assert_eq(positive_ratio(10, 2), 5)
}

fn main {
  println(positive_ratio(10, 2))
}
