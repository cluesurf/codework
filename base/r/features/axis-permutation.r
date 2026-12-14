cube <- array(1L:12L, dim = c(2L, 3L, 2L))
permuted <- aperm(cube, perm = c(2L, 1L, 3L))

print(dim(permuted))
print(permuted[3L, 2L, 1L] == cube[2L, 3L, 1L])

grid <- matrix(1L:6L, nrow = 2L, ncol = 3L, byrow = TRUE)
print(aperm(grid, perm = c(2L, 1L)))
