contract PrimeSequence {
  fn inspectPrimes() -> (u64, u64, u64) {
    let primes: [u64; 5] = [2, 3, 5, 7, 11];
    return (primes.len(), primes[0], primes[4]);
  }

  entry verify_primes() {
    let (count, first, last) = inspectPrimes();
    guard count == 5;
    guard first == 2;
    guard last == 11;
  }
}
