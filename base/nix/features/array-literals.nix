let
  primes = [ 2 3 5 7 11 ];
  inspectPrimes = {
    length = builtins.length primes;
    first = builtins.head primes;
    last = builtins.elemAt primes (builtins.length primes - 1);
  };
in
assert inspectPrimes.length == 5;
assert inspectPrimes.first == 2;
assert inspectPrimes.last == 11;
inspectPrimes
