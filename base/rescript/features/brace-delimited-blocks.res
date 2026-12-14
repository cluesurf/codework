let clamp = (value: int, low: int, high: int): int => {
  if value < low {
    low
  } else if value > high {
    high
  } else {
    value
  }
}

assert(clamp(15, 0, 10) == 10)
assert(clamp(-3, 0, 10) == 0)
assert(clamp(7, 0, 10) == 7)
Console.log(clamp(15, 0, 10))
