main <- function() {
  args <- commandArgs(trailingOnly = TRUE)
  if (length(args) < 1L) {
    stop("Usage: main.R <input_file> [top_n]")
  }

  file_path <- args[1L]
  top_n <- if (length(args) >= 2L) max(0L, as.integer(args[2L])) else 10L

  suppressWarnings(try(Sys.setlocale("LC_COLLATE", "C"), silent = TRUE))

  file_size <- file.info(file_path)$size
  if (is.na(file_size) || file_size == 0) {
    cat("total 0 unique 0\n")
    return(invisible(NULL))
  }

  raw_bytes <- readBin(file_path, what = "raw", n = file_size)
  ints <- as.integer(raw_bytes)

  upper <- ints >= 65L & ints <= 90L
  ints[upper] <- ints[upper] + 32L

  non_letter <- ints < 97L | ints > 122L
  ints[non_letter] <- 32L

  ascii_text <- rawToChar(as.raw(ints))
  words <- strsplit(ascii_text, " +", perl = TRUE)[[1L]]
  words <- words[nzchar(words)]

  total_words <- length(words)
  if (total_words == 0L) {
    cat("total 0 unique 0\n")
    return(invisible(NULL))
  }

  uniq <- unique(words)
  counts <- tabulate(match(words, uniq))
  ord <- order(-counts, uniq, method = "radix")

  out_count <- min(top_n, length(ord))
  if (out_count > 0L) {
    idx <- ord[seq_len(out_count)]
    lines <- sprintf("%s %d", uniq[idx], counts[idx])
    cat(paste(lines, collapse = "\n"), "\n", sep = "")
  }

  cat(sprintf("total %d unique %d\n", total_words, length(uniq)))
}

main()
