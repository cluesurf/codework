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
  requested <- if (length(args) >= 1L) suppressWarnings(as.integer(args[1L])) else 14L
  if (is.na(requested)) {
    requested <- 14L
  }

  res <- run_binary_trees(requested)
  cat(sprintf("stretch tree of depth %d\t check: %.0f\n", res$stretch_depth, res$stretch_check))
  for (entry in res$depths) {
    cat(sprintf("%d\t trees of depth %d\t check: %.0f\n", entry$iterations, entry$depth, entry$check))
  }
  cat(sprintf("long lived tree of depth %d\t check: %.0f\n", res$effective_max, res$long_check))
}

main()
