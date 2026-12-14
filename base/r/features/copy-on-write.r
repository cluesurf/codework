# R vectors share backing memory on assignment and clone lazily on write.
original <- c(10L, 20L, 30L)
copy <- original

copy[1L] <- 99L

print(original)
print(copy)
print(identical(original, c(10L, 20L, 30L)))
print(identical(copy, c(99L, 20L, 30L)))
