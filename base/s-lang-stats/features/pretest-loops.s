halvings <- function(n) {
  steps <- 0
  while (n > 1) {
    n <- n %/% 2
    steps <- steps + 1
  }
  steps
}

c(halvings(1), halvings(8))
