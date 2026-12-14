dynamic_sequence <- function() {
  slot <- 10L
  sum_value <- slot + 5L

  slot <- "ten"
  length_value <- nchar(slot)

  c(sum_value, length_value)
}

print(dynamic_sequence())
