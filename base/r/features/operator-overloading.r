vec2 <- function(x, y) {
  structure(list(x = x, y = y), class = "vec2")
}

`+.vec2` <- function(left, right) {
  vec2(left$x + right$x, left$y + right$y)
}

format.vec2 <- function(x, ...) {
  sprintf("vec2(%g, %g)", x$x, x$y)
}

print.vec2 <- function(x, ...) {
  cat(format(x), "\n", sep = "")
  invisible(x)
}

total <- vec2(1, 2) + vec2(3, 4)
print(total)
