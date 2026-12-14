function inspectPrimes
  output Integer count;
  output Integer first;
  output Integer last;
protected
  constant Integer primes[5] = {2, 3, 5, 7, 11};
algorithm
  count := size(primes, 1);
  first := primes[1];
  last := primes[end];
end inspectPrimes;
