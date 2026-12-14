proc clamp(value: int, low: int, high: int): int {
  if value < low {
    return low;
  } else if value > high {
    return high;
  } else {
    return value;
  }
}

assert(clamp(15, 0, 10) == 10);
assert(clamp(-3, 0, 10) == 0);
assert(clamp(7, 0, 10) == 7);
writeln(clamp(15, 0, 10), " ", clamp(-3, 0, 10), " ", clamp(7, 0, 10));
