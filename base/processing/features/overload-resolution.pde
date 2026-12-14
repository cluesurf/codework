String describe(int value) {
  return "int: " + value;
}

String describe(String value) {
  return "text: " + value;
}

String describe(int first, int second) {
  return "pair: " + (first + second);
}
