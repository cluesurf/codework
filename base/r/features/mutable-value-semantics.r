swap_and_scale <- function(left, right, factor) {
  left_symbol <- substitute(left)
  right_symbol <- substitute(right)
  if (!is.symbol(left_symbol) || !is.symbol(right_symbol)) {
    stop("arguments must be local variable names")
  }
  if (identical(left_symbol, right_symbol)) {
    stop("exclusivity violation: cannot alias the same variable twice")
  }
  caller <- parent.frame()
  left_value <- get(as.character(left_symbol), envir = caller)
  right_value <- get(as.character(right_symbol), envir = caller)
  assign(as.character(left_symbol), right_value * factor, envir = caller)
  assign(as.character(right_symbol), left_value * factor, envir = caller)
  invisible(NULL)
}

a <- 2L
b <- 5L
swap_and_scale(a, b, 10L)
cat("a =", a, "b =", b, "\n")

status <- tryCatch(
  swap_and_scale(a, a, 10L),
  error = function(problem) conditionMessage(problem)
)
cat(status, "\n")
