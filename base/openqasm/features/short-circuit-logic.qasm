OPENQASM 3.0;

int[32] probeCount = 0;

def probeSideEffect() -> bool {
  probeCount += 1;
  return true;
}

def safeDivides(int[32] divisor, int[32] dividend) -> bool {
  return (divisor != 0) && ((dividend % divisor) == 0);
}

bool divides = safeDivides(0, 10);
bool skipped = true || probeSideEffect();
