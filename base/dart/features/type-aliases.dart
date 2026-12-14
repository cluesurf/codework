typedef Point2D = (double, double);

double manhattan(Point2D point) {
  final (x, y) = point;
  return x.abs() + y.abs();
}

void main() {
  print(manhattan((3.0, 4.0)));
}
