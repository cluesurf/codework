void main() {
  // Dart supports hexadecimal literals directly and parses other radices.
  const hexValue = 0x2A;
  final binaryValue = int.parse('101010', radix: 2);
  final octalValue = int.parse('52', radix: 8);

  print(binaryValue == 42 && octalValue == 42 && hexValue == 42);
  print('$binaryValue, $octalValue, $hexValue');
}
