module Bounds {
  fun clamp (value : Number, low : Number, high : Number) : Number {
    if (value < low) {
      low
    } else if (value > high) {
      high
    } else {
      value
    }
  }
}
