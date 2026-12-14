# Structured documentation comments use roxygen2 (#' tags) to generate .Rd docs.

#' Double an integer value
#'
#' @param n Numeric or integer value to double.
#' @return The input multiplied by 2.
#' @export
double <- function(n) {
  n * 2L
}

print(double(6L))
