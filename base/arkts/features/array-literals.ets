export function inspectPrimes(): [number, number, number] {
  const primes: number[] = [2, 3, 5, 7, 11];
  return [primes.length, primes[0], primes[primes.length - 1]];
}

console.log(inspectPrimes());
