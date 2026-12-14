sum_all <- function(...) {
  values <- list(...)
  total <- 0L
  for (value in values) {
    total <- total + value
  }
  total
}

print(sum_all(1L, 2L, 3L, 4L))
print(sum_all())
