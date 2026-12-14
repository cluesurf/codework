count_digits <- function(n) {
  remaining <- abs(as.integer(n))
  digits <- 0L
  repeat {
    digits <- digits + 1L
    remaining <- remaining %/% 10L
    if (remaining == 0L) break
  }
  digits
}

print(count_digits(0L))
print(count_digits(4096L))
