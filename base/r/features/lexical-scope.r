base <- 10L

add_base <- function(x) {
  x + base
}

call_with_shadow <- function() {
  base <- 100L
  add_base(5L)
}

print(call_with_shadow())
