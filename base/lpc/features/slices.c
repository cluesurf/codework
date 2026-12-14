int sum_middle_slice() {
  int *elements = ({ 10, 20, 30, 40, 50 });
  int *middle = elements[1..3];
  int total = 0;
  foreach (int value in middle) {
    total += value;
  }
  return total;
}
