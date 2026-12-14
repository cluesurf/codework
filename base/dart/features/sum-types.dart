import 'dart:math' as math;

sealed class Shape {
  const Shape();
}

final class Circle extends Shape {
  final double radius;
  const Circle(this.radius);
}

final class Rectangle extends Shape {
  final double width;
  final double height;
  const Rectangle(this.width, this.height);
}

double area(Shape shape) => switch (shape) {
      Circle(:final radius) => math.pi * radius * radius,
      Rectangle(:final width, :final height) => width * height,
    };

void main() {
  print(area(const Circle(2.0)).toStringAsFixed(5));
  print(area(const Rectangle(3.0, 4.0)));
}
