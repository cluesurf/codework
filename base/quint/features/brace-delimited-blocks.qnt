module brace_delimited_blocks {
  pure def clamp(value: int, low: int, high: int): int = {
    if (value < low) {
      low
    } else {
      if (value > high) {
        high
      } else {
        value
      }
    }
  }

  run clampTest = {
    assert(clamp(15, 0, 10) == 10 and clamp(-3, 0, 10) == 0 and clamp(7, 0, 10) == 7)
  }
}
