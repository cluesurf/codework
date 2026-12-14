import 'dart:typed_data';

void main(List<String> args) {
  final limit = args.isNotEmpty ? int.parse(args[0]) : 1000000;

  if (limit < 2) {
    print('0 0 0');
    return;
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

  print('$count $lastPrime $sum');
}
