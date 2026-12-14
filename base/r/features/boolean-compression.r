compress <- function(mask, values) {
  values[as.logical(mask)]
}

values <- c(10L, 20L, 30L, 40L, 50L)
mask <- c(TRUE, FALSE, TRUE, FALSE, TRUE)

print(compress(mask, values))
print(compress(c(0L, 0L, 0L), c(1L, 2L, 3L)))
