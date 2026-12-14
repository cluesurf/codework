export function inspectPrimes() {
  const primes = [2, 3, 5, 7, 11]
  return [primes.length, primes[0], primes[primes.length - 1]]
}

export function PrimeSummary() {
  const [length, first, last] = inspectPrimes()
  return <output>{`${length}: ${first}..${last}`}</output>
}
