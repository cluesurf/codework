int stringLengthOrMinusOne(Object value) {
  try {
    final text = value as String;
    return text.length;
  } on TypeError {
    return -1;
  }
}

void main() {
  print(stringLengthOrMinusOne('hello'));
  print(stringLengthOrMinusOne(42));
}
