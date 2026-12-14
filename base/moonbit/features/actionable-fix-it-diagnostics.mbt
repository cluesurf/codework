// Running `moon check` on `let total_count = 1; total_cout + 1` or reassigning
// an immutable `let count = 1` prints exact line/column spans and fix suggestions
// (adding `mut` or renaming `total_cout` to `total_count`).
fn increment_total() -> Int {
  let mut total_count = 1
  total_count += 1
  total_count
}

fn main {
  println(increment_total())
}
