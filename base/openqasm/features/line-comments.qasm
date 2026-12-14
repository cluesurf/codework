OPENQASM 3.0;

// Multiplies the input integer by two.
def doubleValue(int[32] n) -> int[32] {
  return 2 * n; // multiply argument by 2
}

int[32] doubled = doubleValue(21);
