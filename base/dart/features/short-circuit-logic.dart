var probeCount = 0;

bool safeDivides(int divisor, int dividend) {
  return divisor != 0 && (dividend % divisor == 0);
}

bool probeSideEffect() {
  probeCount++;
  return true;
}

void main() {
  print(safeDivides(0, 10));
  final skipped = true || probeSideEffect();
  print('skipped=$skipped probeCount=$probeCount');
}
