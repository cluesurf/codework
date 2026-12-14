items <- c(3, -1, 4, -2, 5)
total <- 0

for (item in items) {
  if (item < 0) {
    next
  }
  total <- total + item
}
total
