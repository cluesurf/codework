makeAdder <- function(step) {
  force(step)
  function(x) x + step
}

addFive <- makeAdder(5)
addFive(7)
