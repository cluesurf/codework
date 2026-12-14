# Compile source to portable R bytecode (.Rc) and execute on R's bytecode VM:
#   compiler::cmpfile("hello.r", "hello.Rc")
#   compiler::loadcmp("hello.Rc")
library(compiler)

hello <- function() {
  cat("Hello, Ada!\n")
}

compiled_hello <- cmpfun(hello)
compiled_hello()
