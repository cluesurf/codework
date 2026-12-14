(int, int, int) inspectPrimes() {
  const primes = [2, 3, 5, 7, 11];
  return (primes.length, primes.first, primes.last);
}

void main() {
  print(inspectPrimes());
}
