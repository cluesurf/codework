String requireUpper(String? text) {
  return text!.toUpperCase();
}

void main() {
  print(requireUpper('ada'));
  // requireUpper(null); // Throws a runtime TypeError (null check on null value).
}
