pub fn classify(temperature: Int) -> String {
  let tier = case temperature {
    value if value >= 30 -> "hot"
    value if value >= 15 -> "mild"
    _ -> "cold"
  }
  tier
}

pub fn demo() -> #(String, String, String) {
  #(classify(32), classify(20), classify(5))
}
