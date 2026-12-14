sum_pair <- function(a, b) {
  left <- a + 1L
  right <- b + 1L
  left + right
}

print(sum_pair(3L, 4L))
print(sum_pair(0L, 0L))
