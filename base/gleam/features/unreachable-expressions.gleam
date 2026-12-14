import gleam/int

pub fn parity_label(n: Int) -> String {
  case int.absolute_value(n) % 2 {
    0 -> "even"
    1 -> "odd"
    _ -> panic as "unreachable remainder modulo 2"
  }
}

pub fn demo() -> #(String, String) {
  #(parity_label(4), parity_label(7))
}
