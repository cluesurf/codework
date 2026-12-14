abstract class Shape {
  double area();

  String summary() => 'area=${area().toStringAsFixed(1)}';
}

class Rectangle extends Shape {
  final double width;
  final double height;

  Rectangle(this.width, this.height);

  @override
  double area() => width * height;
}

void main() {
  print(Rectangle(4.0, 5.0).summary());
  // Shape(); // Compile-time error: abstract classes cannot be instantiated.
}
