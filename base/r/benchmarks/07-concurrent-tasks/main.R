decode_chunked <- function(body) {
  parts <- character(0)
  pos <- 1L
  total <- nchar(body, type = "bytes")
  while (pos <= total) {
    rest <- substr(body, pos, total)
    crlf <- regexpr("\r\n", rest, fixed = TRUE)[1L]
    if (crlf < 1L) {
      break
    }
    size_line <- trimws(substr(rest, 1L, crlf - 1L))
    semi <- regexpr(";", size_line, fixed = TRUE)[1L]
    size_hex <- if (semi > 0L) trimws(substr(size_line, 1L, semi - 1L)) else size_line
    chunk_size <- suppressWarnings(strtoi(size_hex, base = 16L))
    if (is.na(chunk_size) || chunk_size == 0L) {
      break
    }
    data_start <- pos + crlf + 1L
    data_end <- min(total, data_start + chunk_size - 1L)
    parts <- c(parts, substr(body, data_start, data_end))
    pos <- data_start + chunk_size + 2L
  }
  paste(parts, collapse = "")
}

parse_http_response <- function(job_id, raw_resp) {
  m <- regexec("^HTTP/[0-9]+\\.[0-9]+\\s+([0-9]+)", raw_resp)
  captures <- regmatches(raw_resp, m)[[1L]]
  if (length(captures) < 2L) {
    return(list(id = job_id, status = "timeout", detail = 0))
  }
  code <- as.integer(captures[2L])
  if (is.na(code)) {
    return(list(id = job_id, status = "timeout", detail = 0))
  }
  if (code != 200L) {
    return(list(id = job_id, status = "http_error", detail = code))
  }

  sep <- regexpr("\r\n\r\n", raw_resp, fixed = TRUE)[1L]
  sep_len <- 4L
  if (sep < 1L) {
    sep <- regexpr("\n\n", raw_resp, fixed = TRUE)[1L]
    sep_len <- 2L
  }
  if (sep < 1L) {
    return(list(id = job_id, status = "timeout", detail = 0))
  }

  headers <- tolower(substr(raw_resp, 1L, sep - 1L))
  body <- substr(raw_resp, sep + sep_len, nchar(raw_resp, type = "bytes"))
  if (grepl("transfer-encoding:[ \t]*chunked", headers)) {
    body <- decode_chunked(body)
  }

  val <- suppressWarnings(as.numeric(trimws(body)))
  if (is.na(val)) {
    return(list(id = job_id, status = "timeout", detail = 0))
  }
  list(id = job_id, status = "ok", detail = val)
}

run_job <- function(host, port, job_id, timeout_ms) {
  deadline <- proc.time()[["elapsed"]] + timeout_ms / 1000.0
  con <- tryCatch(
    socketConnection(
      host = host,
      port = port,
      server = FALSE,
      blocking = FALSE,
      open = "r+b",
      timeout = 5L
    ),
    error = function(e) NULL
  )
  if (is.null(con)) {
    return(list(id = job_id, status = "timeout", detail = 0))
  }
  on.exit(try(close(con), silent = TRUE), add = TRUE)

  encoded_id <- utils::URLencode(job_id, reserved = TRUE)
  req <- sprintf(
    "GET /job/%s HTTP/1.1\r\nHost: %s:%d\r\nConnection: close\r\n\r\n",
    encoded_id,
    host,
    port
  )

  rem <- deadline - proc.time()[["elapsed"]]
  if (rem <= 0 || !isTRUE(socketSelect(list(con), write = TRUE, timeout = rem)[1L])) {
    return(list(id = job_id, status = "timeout", detail = 0))
  }

  wrote <- tryCatch(
    {
      writeBin(charToRaw(req), con)
      TRUE
    },
    error = function(e) FALSE
  )
  if (!wrote) {
    return(list(id = job_id, status = "timeout", detail = 0))
  }

  chunks <- list()
  repeat {
    rem <- deadline - proc.time()[["elapsed"]]
    if (rem <= 0) {
      return(list(id = job_id, status = "timeout", detail = 0))
    }
    ready <- socketSelect(list(con), write = FALSE, timeout = rem)
    if (!isTRUE(ready[1L])) {
      return(list(id = job_id, status = "timeout", detail = 0))
    }
    part <- tryCatch(readBin(con, what = "raw", n = 4096L), error = function(e) raw(0))
    if (length(part) == 0L) {
      break
    }
    chunks[[length(chunks) + 1L]] <- part
  }

  if (length(chunks) == 0L) {
    return(list(id = job_id, status = "timeout", detail = 0))
  }

  raw_resp <- rawToChar(unlist(chunks, use.names = FALSE))
  parse_http_response(job_id, raw_resp)
}

main <- function() {
  args <- commandArgs(trailingOnly = TRUE)
  if (length(args) < 3L) {
    stop("Usage: main.R <base_url> <jobs_file> <concurrency>")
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

  results <- if (length(jobs) > 0L) {
    worker_count <- min(concurrency, length(jobs))
    if (.Platform$OS.type == "unix" && worker_count > 1L) {
      parallel::mclapply(
        jobs,
        function(job) run_job(host, port, job$id, job$timeout_ms),
        mc.cores = worker_count,
        mc.preschedule = TRUE
      )
    } else {
      lapply(jobs, function(job) run_job(host, port, job$id, job$timeout_ms))
    }
  } else {
    list()
  }

  if (length(results) > 0L) {
    ids <- vapply(results, function(item) item$id, character(1L))
    results <- results[order(ids, method = "radix")]
  }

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
