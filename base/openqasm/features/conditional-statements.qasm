OPENQASM 3.0;

// Encodes sign tags: 1 = pos, 0 = zero, -1 = neg
def recordSign(int[32] n, mutable array[int[32], 3] log, int[32] slot) {
  if (n > 0) {
    log[slot] = 1;
  } else if (n == 0) {
    log[slot] = 0;
  } else {
    log[slot] = -1;
  }
}

array[int[32], 3] log = {0, 0, 0};
recordSign(7, log, 0);
recordSign(0, log, 1);
recordSign(-4, log, 2);
