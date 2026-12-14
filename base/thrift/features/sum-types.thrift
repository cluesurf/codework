// Tagged sum type Shape using Thrift's native union construct
struct Circle {
  1: required double radius,
}

struct Rectangle {
  1: required double width,
  2: required double height,
}

union Shape {
  1: Circle circle,
  2: Rectangle rectangle,
}

service GeometryService {
  double area(1: required Shape shape),
}
