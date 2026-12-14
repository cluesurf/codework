int floorDivide(int dividend, int divisor) {
  return (dividend / divisor).floor();
}

void main() {
  // floorDivide rounds toward negative infinity; Dart's ~/ truncates toward zero.
  print('floor(7, 2) = ${floorDivide(7, 2)}');
  print('floor(-7, 2) = ${floorDivide(-7, 2)} vs truncating (-7 ~/ 2) = ${-7 ~/ 2}');
  print('floor(-7, -2) = ${floorDivide(-7, -2)}');
}
