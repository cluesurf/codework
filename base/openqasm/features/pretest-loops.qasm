OPENQASM 3.0;

def halvings(int[32] n) -> int[32] {
  int[32] steps = 0;
  while (n > 1) {
    n = n / 2;
    steps += 1;
  }
  return steps;
}

int[32] zeroSteps = halvings(1);
int[32] fourSteps = halvings(16);
