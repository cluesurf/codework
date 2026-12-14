c(NA == NA, NA & FALSE, NA | TRUE)

rows <- data.frame(name = c("Ada", "Ben"), bonus = c(10, NA))
filtered <- subset(rows, bonus != 10)
filtered
