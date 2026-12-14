int *inspect_primes() {
  int *primes = ({ 2, 3, 5, 7, 11 });
  return ({ sizeof(primes), primes[0], primes[<1] });
}
