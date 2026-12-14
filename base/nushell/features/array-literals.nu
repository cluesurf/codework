def inspect-primes []: nothing -> list<int> {
  let primes = [2, 3, 5, 7, 11]
  [($primes | length), ($primes | first), ($primes | last)]
}

print (inspect-primes)
