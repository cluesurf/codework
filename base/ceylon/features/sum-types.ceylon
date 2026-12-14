abstract class Shape() of Circle | Rectangle {}
class Circle(shared Float radius) extends Shape() {}
class Rectangle(shared Float width, shared Float height) extends Shape() {}

Float area(Shape shape)
        => switch (shape)
           case (is Circle) 3.141592653589793 * shape.radius * shape.radius
           case (is Rectangle) shape.width * shape.height;

shared void run() {
    print(area(Circle(2.0)));
    print(area(Rectangle(3.0, 4.0)));
}
