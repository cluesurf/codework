re 0.1 compact
unit @parity

fn @parity_label(%n: int) -> text.utf8 {
  %label = if %n % 2 == 0 { "even" } else { "odd" }
  return %label
}

fn @demo() -> (text.utf8, text.utf8) {
  return (@parity_label(4), @parity_label(7))
}
