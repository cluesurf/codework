inspect-primes() = {
  let primes = [2, 3, 5, 7, 11]
  let count = list.length(primes)
  let first = list.get(primes, 0)
  let last = list.get(primes, count - 1)
  (count, first, last)
}
