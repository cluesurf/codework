int Function(int) makeAdder(int step) {
  return (int value) {
    return value + step;
  };
}

void main() {
  final addFive = makeAdder(5);
  print(addFive(7));
  print(makeAdder(10)(3));
}
