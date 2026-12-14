function countWords(words, count, counts,    i) {
  for (i = 1; i <= count; i++) {
    counts[words[i]]++
  }
}

BEGIN {
  wordCount = split("apple pear apple", words, " ")
  countWords(words, wordCount, counts)
  print "apple=" counts["apple"]
  print "pear=" counts["pear"]
  print "banana=" (counts["banana"] + 0)
}
