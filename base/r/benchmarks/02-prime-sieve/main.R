main <- function() {
  args <- commandArgs(trailingOnly = TRUE)
  limit <- if (length(args) >= 1L) suppressWarnings(as.integer(args[1L])) else 1000000L

  if (is.na(limit) || limit < 2L) {
    cat("0 0 0\n")
    return(invisible(NULL))
  }

  is_prime <- rep(TRUE, limit)
  is_prime[1L] <- FALSE

  root <- as.integer(floor(sqrt(limit)))
  if (root >= 2L) {
    for (p in seq.int(2L, root)) {
      if (is_prime[p]) {
        start <- p * p
        if (start <= limit) {
          is_prime[seq.int(start, limit, by = p)] <- FALSE
        }
      }
    }
  }

  primes <- which(is_prime)
  count <- length(primes)
  last_prime <- if (count > 0L) primes[count] else 0L
  total <- sum(as.numeric(primes))

  cat(sprintf("%d %d %.0f\n", count, last_prime, total))
}

main()
