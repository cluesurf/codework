int parsePositive(String text) {
  final value = int.parse(text);
  if (value <= 0) {
    throw FormatException('Expected a positive integer', text);
  }
  return value;
}

int safePositive(String text) {
  try {
    return parsePositive(text);
  } on FormatException {
    return 0;
  }
}

void main() {
  print(safePositive('12'));
  print(safePositive('-4'));
}
