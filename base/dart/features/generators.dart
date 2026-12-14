Iterable<int> fibonacci() sync* {
  var current = 0;
  var next = 1;
  while (true) {
    yield current;
    final sum = current + next;
    current = next;
    next = sum;
  }
}

void main() {
  print(fibonacci().take(6).toList());
}
