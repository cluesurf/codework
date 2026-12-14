int total_word_length() {
  string *words = ({ "ant", "bear", "cat" });
  int total = 0;
  foreach (string word in words) {
    total += strlen(word);
  }
  return total;
}
