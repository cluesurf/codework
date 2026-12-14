int sumPowersBelow(int limit) {
  var total = 0;
  for (var x = 1; x < limit; x *= 2) {
    total += x;
  }
  return total;
}

void main() {
  print(sumPowersBelow(100));
  print(sumPowersBelow(10));
}
