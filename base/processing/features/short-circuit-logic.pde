int probeCount = 0;

boolean safeDivides(int divisor, int dividend) {
  return divisor != 0 && (dividend % divisor == 0);
}

boolean probeSideEffect() {
  probeCount++;
  return true;
}

void setup() {
  boolean first = safeDivides(0, 10);
  boolean second = true || probeSideEffect();
  println(first + " " + second + " " + probeCount);
  exit();
}
