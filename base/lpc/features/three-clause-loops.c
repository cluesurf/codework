int sum_powers_of_two() {
  int sum = 0;
  for (int x = 1; x < 100; x *= 2) {
    sum += x;
  }
  return sum;
}
