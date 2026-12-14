int sumPositive(List<int> items) {
  var total = 0;
  for (final item in items) {
    if (item < 0) {
      continue;
    }
    total += item;
  }
  return total;
}

void main() {
  print(sumPositive([3, -1, 4, -2, 5]));
  print(sumPositive([-5, -1]));
}
