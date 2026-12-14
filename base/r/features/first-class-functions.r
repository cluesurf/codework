add_one <- function(x) x + 1L
square <- function(x) x * x

apply_all <- function(operations, value) {
  current <- value
  for (operation in operations) {
    current <- operation(current)
  }
  current
}

pipeline <- list(add_one, square)
print(apply_all(pipeline, 3L))
