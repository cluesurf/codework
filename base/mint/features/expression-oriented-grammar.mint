module Parity {
  fun parityLabel (n : Number) : String {
    let label =
      if (n % 2 == 0) {
        "even"
      } else {
        "odd"
      }

    label
  }
}
