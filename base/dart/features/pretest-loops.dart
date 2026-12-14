int halvings(int n) {
  var steps = 0;
  var value = n;
  while (value > 1) {
    value ~/= 2;
    steps++;
  }
  return steps;
}

void main() {
  print(halvings(16));
  print(halvings(1));
}
