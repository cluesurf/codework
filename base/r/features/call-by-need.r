compute_count <- 0L

compute_score <- function() {
  compute_count <<- compute_count + 1L
  21L
}

ignore_first <- function(lazy_value, fallback) {
  fallback
}

add_self <- function(lazy_value) {
  lazy_value + lazy_value
}

ignored <- ignore_first(compute_score(), 9L)
print(c(result = ignored, count = compute_count))

doubled <- add_self(compute_score())
print(c(result = doubled, count = compute_count))
