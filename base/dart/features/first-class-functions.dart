int addOne(int value) => value + 1;
int square(int value) => value * value;

int applyAll(List<int Function(int)> operations, int start) {
  var current = start;
  for (final operation in operations) {
    current = operation(current);
  }
  return current;
}

void main() {
  final pipeline = <int Function(int)>[addOne, square];
  print(applyAll(pipeline, 3));
}
