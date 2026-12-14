prefix_sums <- cumsum(c(3L, 1L, 4L, 1L, 5L))
prefix_products <- Reduce(`*`, c(1L, 2L, 3L, 4L), accumulate = TRUE)

print(prefix_sums)
print(prefix_products)
