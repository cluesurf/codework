import 'dart:math' as math;

double hypotenuse(double width, double height) {
  double square(double value) => value * value;
  return math.sqrt(square(width) + square(height));
}

void main() {
  print(hypotenuse(3.0, 4.0));
  print(hypotenuse(5.0, 12.0));
}
