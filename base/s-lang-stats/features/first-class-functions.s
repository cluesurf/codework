addOne <- function(x) x + 1
square <- function(x) x * x
ops <- list(addOne, square)

value <- 3
for (fn in ops) {
  value <- fn(value)
}
value
