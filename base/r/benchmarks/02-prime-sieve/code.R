sieve_primes <- function(limit) {
  if (is.na(limit) || limit < 2L) {
    return(list(count = 0L, last_prime = 0L, total = 0.0))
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

  list(count = count, last_prime = last_prime, total = total)
}
