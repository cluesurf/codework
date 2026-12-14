export function inspectPrimes(): Array<i32> {
  const primes: Array<i32> = [2, 3, 5, 7, 11];
  return [primes.length, primes[0], primes[primes.length - 1]];
}

const summary = inspectPrimes();
assert(summary[0] == 5 && summary[1] == 2 && summary[2] == 11);
