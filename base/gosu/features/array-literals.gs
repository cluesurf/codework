function inspectPrimes() : List<Integer> {
  var primes = new int[] {2, 3, 5, 7, 11}
  return {primes.length, primes[0], primes[primes.length - 1]}
}

print(inspectPrimes())
