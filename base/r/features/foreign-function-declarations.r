# Compile C wrapper with: R CMD SHLIB c_abs.c
#   #include <stdlib.h>
#   void r_c_abs(const int *value, int *result) { *result = abs(*value); }

c_abs <- function(value) {
  .C(
    "r_c_abs",
    value = as.integer(value),
    result = integer(1L),
    PACKAGE = "c_abs"
  )$result
}

# dyn.load(paste0("c_abs", .Platform$dynlib.ext))
# c_abs(-42L) -> 42L
# c_abs(17L) -> 17L
