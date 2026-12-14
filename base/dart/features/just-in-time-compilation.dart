// Run on the Dart JIT VM (hot loops tier up to optimized machine code):
// dart run sum_step.dart
int sumStep(int limit) {
  var total = 0;
  for (var value = 1; value <= limit; value++) {
    total += value;
  }
  return total;
}

void main() {
  print(sumStep(100000));
}
