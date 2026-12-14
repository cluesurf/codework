halvings <- function(n) {
  count <- 0L
  while (n > 1L) {
    n <- n %/% 2L
    count <- count + 1L
  }
  count
}

print(halvings(16L))
print(halvings(1L))
