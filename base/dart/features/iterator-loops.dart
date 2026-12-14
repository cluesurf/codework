int totalCharacters(List<String> words) {
  var total = 0;
  for (final word in words) {
    total += word.length;
  }
  return total;
}

void main() {
  print(totalCharacters(['ant', 'bear', 'cat']));
  print(totalCharacters([]));
}
