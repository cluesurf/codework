Never fail(String message) {
  throw StateError(message);
}

int requirePositive(int value) {
  if (value > 0) {
    return value;
  }
  return fail('expected a positive integer');
}

void main() {
  print(requirePositive(8));
}
