int totalWordLength() {
  String[] words = { "ant", "bear", "cat" };
  int total = 0;
  for (String word : words) {
    total += word.length();
  }
  return total;
}
