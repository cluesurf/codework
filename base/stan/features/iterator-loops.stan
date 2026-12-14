functions {
  int total_lengths(array[] int word_lengths) {
    int total = 0;
    for (length_value in word_lengths) {
      total += length_value;
    }
    return total;
  }
}

generated quantities {
  // Word lengths for "ant", "bear", and "cat".
  array[3] int words = {3, 4, 3};
  array[0] int empty_words;
  int char_total = total_lengths(words);       // 10
  int empty_total = total_lengths(empty_words); // 0
}
