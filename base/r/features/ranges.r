sum_even_range <- function(start, stop, step) {
  values <- seq(from = start, to = stop, by = step)
  sum(values)
}

evens <- seq(2L, 10L, by = 2L)
print(evens)
print(sum_even_range(2L, 10L, 2L))
