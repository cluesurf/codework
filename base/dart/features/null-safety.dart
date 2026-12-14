String? findCity(String code) {
  return code == 'BKY' ? 'Berkeley' : null;
}

String cityOrUnknown(String code) {
  final city = findCity(code);
  return city ?? 'unknown';
}

void main() {
  print(cityOrUnknown('BKY'));
  print(cityOrUnknown('ZZZ'));
}
