int sumNonZero(List<int> items) {
  var total = 0;
  for (final item in items) {
    if (item == 0)
      ;
    else
      total += item;
  }
  return total;
}

void main() {
  print(sumNonZero([0, 4, 0, 6]));
  print(sumNonZero([0, 0]));
}
