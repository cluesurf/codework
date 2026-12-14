// Profile CPU hotspots and timeline events with:
// dart run --observe --pause-isolates-on-exit bin/fib.dart
import 'dart:developer';

int fib(int n) => n <= 1 ? n : fib(n - 1) + fib(n - 2);

void main() {
  final result = Timeline.timeSync('fib', () => fib(30));
  print(result);
}
