namespace ArrayLiteralsDemo;

method InspectPrimes: tuple of (Integer, Integer, Integer);
begin
  var primes: array of Integer := [2, 3, 5, 7, 11];
  exit (length(primes), primes[0], primes[length(primes) - 1]);
end;

end.
