extension StringWords on String {
  List<String> words() {
    final trimmed = trim();
    if (trimmed.isEmpty) return [];
    return trimmed.split(RegExp(r'\s+'));
  }
}

void main() {
  print('alpha beta gamma'.words());
}
