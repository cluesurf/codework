int clamp(int value, {required int low, required int high}) {
  if (value < low) return low;
  if (value > high) return high;
  return value;
}

void main() {
  print(clamp(15, low: 0, high: 10));
  // clamp(value: 15, low: 0, high: 10); // Compile-time error: 'value' is positional-only.
}
