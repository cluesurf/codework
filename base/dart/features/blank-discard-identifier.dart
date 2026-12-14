B secondValue<A, B>((A, B) pair) {
  final (_, second) = pair;
  return second;
}

void main() {
  print(secondValue((10, 42)));
  print(secondValue(('skip', 'keep')));
}
