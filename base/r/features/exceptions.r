parse_positive <- function(text) {
  value <- suppressWarnings(as.integer(text))
  if (is.na(value) || value <= 0L) {
    stop(sprintf("expected positive integer, got: %s", text))
  }
  value
}

safe_positive <- function(text) {
  tryCatch(
    parse_positive(text),
    error = function(error) 0L
  )
}

print(safe_positive("12"))
print(safe_positive("-4"))
