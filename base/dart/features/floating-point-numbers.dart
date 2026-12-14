double circleArea(double radius) {
  return 3.141592653589793 * radius * radius;
}

void main() {
  print(circleArea(2.5));
  final infiniteValue = 1.0 / 0.0;
  final notANumber = 0.0 / 0.0;
  print('infinite=${infiniteValue.isInfinite} value=$infiniteValue');
  print('isNaN=${notANumber.isNaN} selfEqual=${notANumber == notANumber}');
}
