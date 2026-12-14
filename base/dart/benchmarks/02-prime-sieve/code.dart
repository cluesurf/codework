import 'dart:typed_data';

(int, int, int) sievePrimes(int limit) {
  if (limit < 2) {
    return (0, 0, 0);
  }

  final isPrime = Uint8List(limit + 1);
  isPrime.fillRange(2, limit + 1, 1);

  for (var p = 2; p * p <= limit; p++) {
    if (isPrime[p] != 0) {
      for (var m = p * p; m <= limit; m += p) {
        isPrime[m] = 0;
      }
    }
  }

  var count = 0;
  var lastPrime = 0;
  var sum = 0;

  for (var i = 2; i <= limit; i++) {
    if (isPrime[i] != 0) {
      count++;
      lastPrime = i;
      sum += i;
    }
  }

  return (count, lastPrime, sum);
}
