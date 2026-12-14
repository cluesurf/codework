int sum_positives() {
  int *items = ({ 3, -1, 4, -2, 5 });
  int sum = 0;
  foreach (int item in items) {
    if (item < 0) {
      continue;
    }
    sum += item;
  }
  return sum;
}
