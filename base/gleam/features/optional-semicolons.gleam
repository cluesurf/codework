// Gleam terminates expressions with newlines and never uses semicolons.
pub fn sum_pair(a: Int, b: Int) -> Int {
  let left = a + 1
  let right = b + 1
  left + right
}

pub fn demo() -> #(Int, Int) {
  #(sum_pair(3, 4), sum_pair(0, 0))
}
