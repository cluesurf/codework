private int probe_count = 0;

int safe_divides(int divisor, int dividend) {
  return divisor != 0 && (dividend % divisor == 0);
}

int probe_side_effect() {
  probe_count += 1;
  return 1;
}

int *run_short_circuit() {
  int divides = safe_divides(0, 10);
  int short_or = 1 || probe_side_effect();
  return ({ divides, short_or, probe_count });
}
