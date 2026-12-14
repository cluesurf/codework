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
  limit <- if (length(args) >= 1L) suppressWarnings(as.integer(args[1L])) else 1000000L
  res <- sieve_primes(limit)
  cat(sprintf("%d %d %.0f\n", res$count, res$last_prime, res$total))
}

main()
