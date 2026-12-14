int measure(Object value) {
  if (value is String) {
    return value.length;
  }
  if (value is int) {
    return value;
  }
  return 0;
}

void main() {
  print(measure('ada'));
  print(measure(42));
}
