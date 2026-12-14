import std.format : format;
import std.stdio : writeln;

abstract class Shape {
    abstract double area() const;

    string summary() const {
        return format("area=%.1f", area());
    }
}

class Rectangle : Shape {
    double width;
    double height;

    this(double width, double height) {
        this.width = width;
        this.height = height;
    }

    override double area() const {
        return width * height;
    }
}

void main() {
    // auto invalid = new Shape(); // compile error: cannot instantiate abstract class Shape
    Shape shape = new Rectangle(4.0, 5.0);
    writeln(shape.summary());
}
