# Bundle R functions and packages for WebAssembly via webR and rwasm:
#   rwasm::add_pkg("addpkg")
# Call from JavaScript inside webR:
#   await webR.evalRNumber("add(20L, 22L)")  -> 42

add <- function(a, b) {
  a + b
}

print(add(20L, 22L))
