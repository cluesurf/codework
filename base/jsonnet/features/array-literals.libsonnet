local inspectPrimes() =
  local primes = [2, 3, 5, 7, 11];
  [std.length(primes), primes[0], primes[std.length(primes) - 1]];

{
  summary: inspectPrimes(),   // [5, 2, 11]
}
