import 'dart:typed_data';

final class MatrixSummary {
  final int size;
  final double trace;
  final double sum;
  final double first;
  final double center;
  final double last;

  const MatrixSummary(
    this.size,
    this.trace,
    this.sum,
    this.first,
    this.center,
    this.last,
  );
}

MatrixSummary multiplyMatrices(int n, Float64List a, Float64List b) {
  final count = n * n;
  final c = Float64List(count);
  for (var i = 0; i < n; i++) {
    final iRow = i * n;
    for (var k = 0; k < n; k++) {
      final aik = a[iRow + k];
      final kRow = k * n;
      for (var j = 0; j < n; j++) {
        c[iRow + j] += aik * b[kRow + j];
      }
    }
  }

  var trace = 0.0;
  for (var i = 0; i < n; i++) {
    trace += c[i * n + i];
  }
  var sum = 0.0;
  for (var i = 0; i < count; i++) {
    sum += c[i];
  }
  final mid = n ~/ 2;
  return MatrixSummary(n, trace, sum, c[0], c[mid * n + mid], c[count - 1]);
}
