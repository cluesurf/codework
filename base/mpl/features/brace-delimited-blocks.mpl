fn clamp(value: Int, low: Int, high: Int) -> Int {
  if value < low {
    return low;
  }
  if value > high {
    return high;
  }
  return value;
}

let bounded = clamp(140, 0, 127); // 127
