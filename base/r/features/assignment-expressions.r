count_long_words <- function(words) {
  total <- 0L
  for (word in words) {
    if ((word_length <- nchar(word)) > 3L) {
      total <- total + 1L
    }
  }
  total
}

print(count_long_words(c("cat", "apple", "dog", "banana")))
print(count_long_words(c("a", "to", "be")))
