enum Shape {
    Circle(f64),
    Rectangle(f64, f64),
}

fn area(shape: Shape) -> f64 {
    match shape {
        Shape::Circle(radius) => 3.14159265 * radius * radius,
        Shape::Rectangle(width, height) => width * height,
    }
}

fn main() {
    let circle = area(Shape::Circle(2.0));
    let rect = area(Shape::Rectangle(3.0, 4.0));
    assert!((circle - 12.56637).abs() < 1e-4);
    assert_eq!(rect, 12.0);
}
