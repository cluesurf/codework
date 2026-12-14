Iterable<int> inner() sync* {
  yield 1;
  yield 2;
}

Iterable<int> allItems() sync* {
  yield 0;
  yield* inner();
  yield 3;
}

void main() {
  print(allItems().toList());
}
