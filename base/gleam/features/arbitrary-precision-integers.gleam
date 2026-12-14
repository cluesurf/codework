fn power_loop(base: Int, exponent: Int, accumulator: Int) -> Int {
  case exponent <= 0 {
    True -> accumulator
    False -> power_loop(base, exponent - 1, accumulator * base)
  }
}

fn factorial_loop(n: Int, accumulator: Int) -> Int {
  case n <= 1 {
    True -> accumulator
    False -> factorial_loop(n - 1, accumulator * n)
  }
}

pub fn big_numbers() -> #(Int, Int) {
  // On BEAM, Gleam Int values grow automatically beyond 64 bits with exact precision.
  #(power_loop(2, 100, 1), factorial_loop(30, 1))
}
