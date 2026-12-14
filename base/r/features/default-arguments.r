greet <- function(name, punctuation = "!") {
  paste0("Hello, ", name, punctuation)
}

print(greet("Ada"))
print(greet("Ada", "?"))
