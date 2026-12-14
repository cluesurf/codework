import std.math : PI;
import std.stdio : writefln;
import std.sumtype : match, SumType;

struct Circle {
    double radius;
}

struct Rectangle {
    double width;
    double height;
}

alias Shape = SumType!(Circle, Rectangle);

double area(Shape shape) {
    return shape.match!(
        (Circle circle) => PI * circle.radius * circle.radius,
        (Rectangle rectangle) => rectangle.width * rectangle.height,
    );
}

void main() {
    writefln("%.5f %.1f", area(Shape(Circle(2.0))), area(Shape(Rectangle(3.0, 4.0))));
}
