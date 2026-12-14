clamp <- function(value, low, high) {
  if (value < low) {
    return(low)
  }
  if (value > high) {
    return(high)
  }
  value
}

c(clamp(-5, 0, 10), clamp(4, 0, 10), clamp(25, 0, 10))
