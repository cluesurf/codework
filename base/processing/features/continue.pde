int sumPositives() {
  int[] items = { 3, -1, 4, -2, 5 };
  int sum = 0;
  for (int item : items) {
    if (item < 0) {
      continue;
    }
    sum += item;
  }
  return sum;
}
