int contextualDemo(int value) {
  // 'on' is a contextual keyword: valid as a local name and in catch clauses.
  final on = value * 2;
  try {
    return int.parse('$on');
  } on FormatException {
    return 0;
  }
}

void main() {
  print(contextualDemo(5));
}
