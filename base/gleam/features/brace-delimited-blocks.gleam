pub fn clamp(value: Int, low: Int, high: Int) -> Int {
  case value < low {
    True -> {
      low
    }
    False -> {
      case value > high {
        True -> {
          high
        }
        False -> {
          value
        }
      }
    }
  }
}

pub fn demo() -> #(Int, Int, Int) {
  #(clamp(15, 0, 10), clamp(-3, 0, 10), clamp(7, 0, 10))
}
