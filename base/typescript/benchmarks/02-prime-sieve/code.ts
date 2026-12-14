export interface SieveResult {
  count: number
  lastPrime: number
  sum: number
}

export function sievePrimes(limit: number): SieveResult {
  if (limit < 2) {
    return { count: 0, lastPrime: 0, sum: 0 }
  }

  const isPrime = new Uint8Array(limit + 1)
  isPrime.fill(1, 2)

  for (let p = 2; p * p <= limit; p++) {
    if (isPrime[p]) {
      for (let m = p * p; m <= limit; m += p) {
        isPrime[m] = 0
      }
    }
  }

  let count = 0
  let lastPrime = 0
  let sum = 0

  for (let i = 2; i <= limit; i++) {
    if (isPrime[i]) {
      count++
      lastPrime = i
      sum += i
    }
  }

  return { count, lastPrime, sum }
}
