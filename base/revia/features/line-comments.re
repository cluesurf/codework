re 0.1 compact
unit @arithmetic

// Returns twice the given integer input.
fn @double_value(%n: int) -> int {
  return %n * 2 // multiply input by 2
}

fn @demo() -> int {
  return @double_value(21)
}
