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
  if (length(args) < 3L) {
    stop("Usage: test.R <base_url> <jobs_file> <concurrency>")
  }

  suppressWarnings(try(Sys.setlocale("LC_COLLATE", "C"), silent = TRUE))

  base_url <- sub("/+$", "", args[1L])
  jobs_path <- args[2L]
  concurrency <- max(1L, as.integer(args[3L]))

  m <- regexec("^http://([^:/]+)(?::([0-9]+))?", base_url, perl = TRUE)
  captures <- regmatches(base_url, m)[[1L]]
  if (length(captures) < 2L) {
    stop(sprintf("Unsupported base URL: %s", base_url))
  }
  host <- captures[2L]
  port <- if (length(captures) >= 3L && nzchar(captures[3L])) as.integer(captures[3L]) else 80L

  raw_lines <- readLines(jobs_path, warn = FALSE, encoding = "UTF-8")
  jobs <- list()
  for (raw in raw_lines) {
    line <- trimws(raw)
    if (!nzchar(line) || startsWith(line, "#")) {
      next
    }
    parts <- strsplit(line, "[[:space:]]+")[[1L]]
    if (length(parts) >= 2L) {
      jobs[[length(jobs) + 1L]] <- list(id = parts[1L], timeout_ms = as.numeric(parts[2L]))
    }
  }

  results <- run_concurrent_jobs(host, port, jobs, concurrency)

  completed <- 0L
  failed <- 0L
  checksum <- 0.0
  lines <- character(length(results))

  for (idx in seq_along(results)) {
    res <- results[[idx]]
    if (res$status == "ok") {
      completed <- completed + 1L
      checksum <- checksum + res$detail
      lines[idx] <- sprintf("%s ok %.0f", res$id, res$detail)
    } else if (res$status == "http_error") {
      failed <- failed + 1L
      lines[idx] <- sprintf("%s http_error %.0f", res$id, res$detail)
    } else {
      failed <- failed + 1L
      lines[idx] <- sprintf("%s timeout", res$id)
    }
  }

  lines <- c(lines, sprintf("completed %d failed %d checksum %.0f", completed, failed, checksum))
  cat(paste(lines, collapse = "\n"), "\n", sep = "")
}

main()
