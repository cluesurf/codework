class ArrayLiterals {
  static Int[] inspectPrimes() {
    primes := [2, 3, 5, 7, 11]
    return [primes.size, primes.first, primes.last]
  }

  static Void main() {
    echo(inspectPrimes())
  }
}
