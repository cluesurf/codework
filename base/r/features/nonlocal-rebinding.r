make_counter <- function(start) {
  count <- start

  function(step) {
    count <<- count + step
    count
  }
}

counter <- make_counter(10L)
print(counter(3L))
print(counter(2L))
