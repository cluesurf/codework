// Gleam places submodules at nested paths (`src/math.gleam`, `src/math/square_test.gleam`)
// so the nested test submodule loads independently without running on imports of `math`.
import math
import math/square_test

pub fn check_square() -> #(Int, Bool) {
  let result = math.square(5)
  let passed = square_test.verify_square()
  #(result, passed)
}
