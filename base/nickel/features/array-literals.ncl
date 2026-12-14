let primes = [2, 3, 5, 7, 11] in
{
  length = std.array.length primes,
  first = std.array.first primes,
  last = std.array.last primes,
}
