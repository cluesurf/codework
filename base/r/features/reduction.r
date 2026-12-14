grid <- matrix(1L:6L, nrow = 2L, ncol = 3L, byrow = TRUE)

row_sums <- apply(grid, MARGIN = 1L, FUN = function(row) Reduce(`+`, row))
total <- Reduce(`+`, grid)

print(row_sums)
print(total)
