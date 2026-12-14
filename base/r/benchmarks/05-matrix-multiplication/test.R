script_dir <- function() {
  cmd_args <- commandArgs(trailingOnly = FALSE)
  file_arg <- grep("^--file=", cmd_args, value = TRUE)
  if (length(file_arg) > 0L) {
    dirname(normalizePath(sub("^--file=", "", file_arg[1L])))
  } else {
    "."
  }
}

source(file.path(script_dir(), "code.R"))

main <- function() {
  args <- commandArgs(trailingOnly = TRUE)
  if (length(args) < 1L) {
    stop("Usage: test.R <input_file>")
  }

  vals <- scan(args[1L], what = double(), quiet = TRUE)
  res <- multiply_matrices(vals)

  cat(sprintf(
    "size %d\ntrace %.6f\nsum %.6f\ncorners %.6f %.6f %.6f\n",
    res$size,
    res$trace,
    res$sum,
    res$corners[1L],
    res$corners[2L],
    res$corners[3L]
  ))
}

main()
