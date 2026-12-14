greet <- function(name, punctuation = "!") {
  paste("Hello, ", name, punctuation, sep = "")
}

c(greet("Ada"), greet("Ada", "?"))
