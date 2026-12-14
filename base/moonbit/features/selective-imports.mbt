// Selective import brings only `min` and `max` from @stats into scope:
// using @stats { min, max }
// Calling `abs(-3)` fails to compile because `abs` was not imported.
fn min(a : Int, b : Int) -> Int {
  if a < b { a } else { b }
}

fn max(a : Int, b : Int) -> Int {
  if a > b { a } else { b }
}

fn main {
  println("\{min(3, 7)} \{max(3, 7)}")
}
