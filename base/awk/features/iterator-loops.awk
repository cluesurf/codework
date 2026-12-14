function total_chars(words,    key, total) {
  total = 0
  for (key in words) {
    total += length(words[key])
  }
  return total
}

BEGIN {
  split("ant bear cat", words, " ")
  print total_chars(words)
  split("", empty, " ")
  print total_chars(empty)
}
