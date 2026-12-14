def inspect_primes : (i64, i64, i64) =
  let primes = [2i64, 3i64, 5i64, 7i64, 11i64]
  in (length primes, head primes, last primes)

entry main : (i64, i64, i64) =
  inspect_primes
