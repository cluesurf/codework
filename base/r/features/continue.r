sum_positive <- function(items) {
  total <- 0L
  for (item in items) {
    if (item < 0L) next
    total <- total + item
  }
  total
}

print(sum_positive(c(3L, -1L, 4L, -2L, 5L)))
print(sum_positive(c(-5L, -1L)))
