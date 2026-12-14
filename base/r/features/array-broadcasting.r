grid <- matrix(c(1L, 2L, 3L, 4L), nrow = 2L, ncol = 2L, byrow = TRUE)
row_bias <- c(10L, 20L)

# sweep() broadcasts the row bias across axis 2 (columns) of every row.
shifted <- sweep(grid, MARGIN = 2L, STATS = row_bias, FUN = `+`)
print(shifted)
