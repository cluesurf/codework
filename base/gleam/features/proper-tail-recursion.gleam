pub fn sum_to(n: Int, accumulator: Int) -> Int {
  case n <= 0 {
    True -> accumulator
    False -> sum_to(n - 1, accumulator + n)
  }
}

pub fn demo() -> Int {
  sum_to(100_000, 0)
}
