make_adder <- function(step) {
  \(value) value + step
}

add_five <- make_adder(5L)
print(add_five(7L))
print(make_adder(10L)(3L))
