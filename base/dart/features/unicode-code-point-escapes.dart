void main() {
  const badge = '\u03BB \u{1F680}';
  final scalarValues = badge.runes.toList();
  print(badge);
  print(scalarValues.map((code) => '0x${code.toRadixString(16).toUpperCase()}').toList());
}
