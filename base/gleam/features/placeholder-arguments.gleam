import gleam/int
import gleam/list

pub fn demo() -> #(List(Int), Int) {
  // Gleam's `_` capture placeholder introduces a fresh positional argument.
  let increment = int.add(_, 1)
  let incremented = list.map([1, 2, 3], increment)

  let subtract_four = int.subtract(_, 4)
  let difference = subtract_four(10)
  #(incremented, difference)
}
