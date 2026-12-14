make_adder <- function(offset) {
  function(value) {
    value + offset
  }
}

add_seven <- make_adder(7L)
add_ten <- make_adder(10L)

print(add_seven(5L))
print(add_ten(5L))
