OPENQASM 3.0;

const int[32] MAX_RETRIES = 3;

def totalAttempts(int[32] extra) -> int[32] {
  return MAX_RETRIES + extra;
}

int[32] attempts = totalAttempts(2);
