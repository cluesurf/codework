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

  raw_lines <- readLines(args[1L], warn = FALSE, encoding = "UTF-8")
  output <- character(0)

  for (raw in raw_lines) {
    line <- trimws(raw)
    if (!nzchar(line) || startsWith(line, "#")) {
      next
    }
    output <- c(output, evaluate_line(line))
  }

  if (length(output) > 0L) {
    cat(paste(output, collapse = "\n"), "\n", sep = "")
  }
}

main()
