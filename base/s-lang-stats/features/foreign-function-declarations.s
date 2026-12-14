# S foreign function interface to a compiled C symbol via dyn.load and .C
dyn.load("libc_abs.so")
c_abs <- function(value) {
  .C("c_abs", x = as.integer(value), out = integer(1))$out
}

c(c_abs(-42L), c_abs(17L))
