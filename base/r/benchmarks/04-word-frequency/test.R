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
    stop("Usage: test.R <input_file> [top_n]")
  }

  file_path <- args[1L]
  top_n <- if (length(args) >= 2L) max(0L, as.integer(args[2L])) else 10L

  suppressWarnings(try(Sys.setlocale("LC_COLLATE", "C"), silent = TRUE))

  file_size <- file.info(file_path)$size
  raw_bytes <- if (is.na(file_size) || file_size == 0) raw(0) else readBin(file_path, what = "raw", n = file_size)
  res <- word_frequencies(raw_bytes, top_n)

  if (length(res$words) > 0L) {
    lines <- sprintf("%s %d", res$words, res$counts)
    cat(paste(lines, collapse = "\n"), "\n", sep = "")
  }

  cat(sprintf("total %d unique %d\n", res$total, res$unique))
}

main()
