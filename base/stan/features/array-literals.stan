functions {
  tuple(int, int, int) inspect_primes() {
    array[5] int primes = {2, 3, 5, 7, 11};
    return (size(primes), primes[1], primes[size(primes)]);
  }
}

generated quantities {
  tuple(int, int, int) summary = inspect_primes(); // (5, 2, 11)
}
