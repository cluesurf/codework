func clamp(value : Int, low : Int, high : Int) : Int {
  if (value < low) {
    return low;
  } else if (value > high) {
    return high;
  } else {
    return value;
  }
};

assert (clamp(15, 0, 10) == 10);
assert (clamp(-3, 0, 10) == 0);
assert (clamp(7, 0, 10) == 7);
