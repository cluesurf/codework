class PrimeInfo {
  count: int
  first: int
  last: int
}

function inspectPrimes() -> PrimeInfo {
  let primes = [2, 3, 5, 7, 11];
  PrimeInfo {
    count: primes.length(),
    first: primes[0],
    last: primes[primes.length() - 1],
  }
}

function main() -> void {
  let info = inspectPrimes();
  log.info(`${info.count}, ${info.first}, ${info.last}`);
}
