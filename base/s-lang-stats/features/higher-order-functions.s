applyTwice <- function(fn, value) {
  fn(fn(value))
}

applyTwice(function(x) x + 3, 4)
