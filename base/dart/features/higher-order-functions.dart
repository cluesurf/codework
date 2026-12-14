int applyTwice(int Function(int) transform, int value) {
  return transform(transform(value));
}

void main() {
  print(applyTwice((x) => x + 3, 4));
  print(applyTwice((x) => x * 2, 3));
}
