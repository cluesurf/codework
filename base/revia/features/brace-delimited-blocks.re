re 0.1 compact
unit @bounds

fn @clamp(%value: int, %low: int, %high: int) -> int {
  if %value < %low {
    return %low
  } else if %value > %high {
    return %high
  } else {
    return %value
  }
}

fn @demo() -> int {
  return @clamp(15, 0, 10)
}
