mat <- matrix(c(1, 3, 2, 4), nrow = 2, ncol = 2)
bias <- c(10, 20)

# Broadcast the 1D row bias across every row of the 2x2 matrix
result <- sweep(mat, 2, bias, "+")
result
