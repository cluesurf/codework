functions {
  int safe_divides(int divisor, int dividend) {
    return divisor != 0 && (dividend % divisor == 0);
  }

  int probe_side_effect(int current_count) {
    print("probe evaluated");
    return current_count + 1;
  }
}

generated quantities {
  int probe_count = 0;
  int divides_zero = safe_divides(0, 10);                  // 0; skips modulo by zero
  int divides_five = safe_divides(5, 10);                  // 1
  int skipped_or = 1 || (probe_side_effect(probe_count) > 0); // 1; probe_count stays 0
}
