import 'code.dart';

void main(List<String> args) {
  final limit = args.isNotEmpty ? int.parse(args[0]) : 1000000;
  final (count, lastPrime, sum) = sievePrimes(limit);
  print('$count $lastPrime $sum');
}
