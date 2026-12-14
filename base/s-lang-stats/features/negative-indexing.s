# In S, negative subscripts drop indices from the vector
tailPair <- function(items) {
  n <- length(items)
  lastTwo <- items[-(1:(n - 2))]
  c(lastTwo[2], lastTwo[1])
}

tailPair(c(10, 20, 30, 40, 50))
