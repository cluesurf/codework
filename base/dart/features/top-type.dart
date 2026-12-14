String describeAny(Object? value) {
  return switch (value) {
    int number => '$number',
    String text => text,
    bool flag => '$flag',
    null => 'null',
    final other => '$other',
  };
}

void main() {
  print(describeAny(42));
  print(describeAny('ok'));
  print(describeAny(true));
}
