pub fn positive_ratio(numerator: Int, denominator: Int) -> Int {
  let assert True = denominator > 0
  numerator / denominator
}

pub fn demo() -> Int {
  positive_ratio(10, 2)
}
