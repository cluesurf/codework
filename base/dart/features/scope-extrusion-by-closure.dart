int Function(int) makeAdder(int offset) {
  return (int value) => value + offset;
}

void main() {
  final addSeven = makeAdder(7);
  final addTen = makeAdder(10);
  print(addSeven(5));
  print(addTen(5));
}
