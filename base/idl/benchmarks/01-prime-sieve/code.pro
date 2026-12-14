FUNCTION prime_sieve_summary, limit
  COMPILE_OPT idl2
  IF limit LT 2ULL THEN RETURN, [0ULL, 0ULL, 0ULL]

  is_prime = REPLICATE(1B, limit + 1ULL)
  is_prime[0] = 0B
  is_prime[1] = 0B

  p = 2ULL
  WHILE p * p LE limit DO BEGIN
    IF is_prime[p] EQ 1B THEN BEGIN
      is_prime[p * p : limit : p] = 0B
    ENDIF
    p = p + 1ULL
  ENDWHILE

  primes = WHERE(is_prime EQ 1B, prime_count, /L64)
  IF prime_count EQ 0LL THEN RETURN, [0ULL, 0ULL, 0ULL]

  last_prime = ULONG64(primes[prime_count - 1LL])
  total_sum = TOTAL(ULONG64(primes), /PRESERVE_TYPE)
  RETURN, [ULONG64(prime_count), last_prime, total_sum]
END
