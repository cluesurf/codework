words <- c("ant", "bear", "cat")
total <- 0

for (word in words) {
  total <- total + nchar(word)
}
total
