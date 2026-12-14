address <- "Line 1
Line 2"

lines <- strsplit(address, "\n", fixed = TRUE)[[1L]]
print(length(lines))
print(lines)
