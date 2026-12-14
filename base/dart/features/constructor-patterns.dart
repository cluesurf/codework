import 'dart:math' as math;

sealed class Shape {
  const Shape();
}

final class Circle extends Shape {
  final double radius;
  const Circle(this.radius);
}

final class Rect extends Shape {
  final double width;
  final double height;
  const Rect(this.width, this.height);
}

double area(Shape shape) => switch (shape) {
      Circle(:final radius) => math.pi * radius * radius,
      Rect(:final width, :final height) => width * height,
    };

void main() {
  print(area(const Rect(3, 4)));
  print(area(const Circle(2)).toStringAsFixed(3));
}
