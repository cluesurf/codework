equal_unknown <- NA == NA
and_false <- NA & FALSE
or_true <- NA | TRUE

rows <- data.frame(
  name = c("Ada", "Ben"),
  bonus = c(10L, NA_integer_)
)
filtered <- subset(rows, bonus != 10L)

print(c(equal_unknown = equal_unknown, and_false = and_false, or_true = or_true))
print(nrow(filtered))
