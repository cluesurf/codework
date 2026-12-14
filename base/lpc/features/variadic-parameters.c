varargs int sum_all(int *values...) {
  int total = 0;
  foreach (int value in values) {
    total += value;
  }
  return total;
}

int run_sum() {
  return sum_all(1, 2, 3, 4);
}
