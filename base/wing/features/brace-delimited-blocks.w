let clamp = (value: num, low: num, high: num): num => {
  if value < low {
    return low;
  }
  if value > high {
    return high;
  }
  return value;
};

assert(clamp(5, 1, 10) == 5);
assert(clamp(-2, 1, 10) == 1);
assert(clamp(15, 1, 10) == 10);
