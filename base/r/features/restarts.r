bad_cell <- function(value) {
  structure(list(message = paste("bad cell:", value)), class = c("bad_cell", "condition"))
}

parse_cell <- function(entry) {
  withRestarts(
    {
      number <- suppressWarnings(as.integer(entry))
      if (is.na(number)) {
        signalCondition(bad_cell(entry))
        stop("unhandled bad cell")
      }
      number
    },
    use_zero = function() 0L,
    skip_entry = function() NULL
  )
}

parse_row <- function(values) {
  unlist(lapply(values, parse_cell))
}

run_with <- function(restart_name) {
  withCallingHandlers(parse_row(c("4", "bad", "6")), bad_cell = function(condition) invokeRestart(restart_name))
}
print(run_with("use_zero"))
print(run_with("skip_entry"))
