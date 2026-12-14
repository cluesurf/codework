enum Shape {
    Circle(f64),
    Rectangle(f64, f64),
}

fn area(shape: Shape) -> f64 {
    return match shape {
        Shape.Circle(radius) => 3.141592653589793 * radius * radius,
        Shape.Rectangle(width, height) => width * height,
    };
}

fn main() {
    print(area(Shape.Circle(2.0))); // 12.56637
    print(area(Shape.Rectangle(3.0, 4.0))); // 12.0
}
