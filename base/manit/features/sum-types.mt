enum Shape {
    Circle(f64),
    Rectangle(f64, f64),
}

fn area(shape: Shape) -> f64 {
    match shape {
        Shape::Circle(radius) => { return 3.141592653589793 * radius * radius; }
        Shape::Rectangle(width, height) => { return width * height; }
    }
}
