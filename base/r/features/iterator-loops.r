total_chars <- function(words) {
  total <- 0L
  for (word in words) {
    total <- total + nchar(word)
  }
  total
}

print(total_chars(c("ant", "bear", "cat")))
print(total_chars(character(0)))
