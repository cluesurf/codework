#let inspect-primes() = {
  let primes = (2, 3, 5, 7, 11)
  (primes.len(), primes.first(), primes.last())
}

#assert.eq(inspect-primes(), (5, 2, 11))
