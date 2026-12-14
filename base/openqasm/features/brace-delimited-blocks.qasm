OPENQASM 3.0;

def clamp(int[32] value, int[32] low, int[32] high) -> int[32] {
  if (value < low) {
    return low;
  }
  if (value > high) {
    return high;
  }
  return value;
}

int[32] clamped = clamp(120, 0, 100);
