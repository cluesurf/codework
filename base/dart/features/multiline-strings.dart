void main() {
  const address = '''Line 1
Line 2''';
  final lines = address.split('\n');
  print(lines.length);
  print(address);
}
