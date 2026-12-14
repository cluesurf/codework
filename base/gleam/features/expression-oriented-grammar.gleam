pub fn parity(number: Int) -> String {
  let label = case number % 2 == 0 {
    True -> "even"
    False -> "odd"
  }
  label
}

pub fn demo() -> #(String, String) {
  #(parity(4), parity(7))
}
