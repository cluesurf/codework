enum Shape {
    Circle(f64),
    Rect(f64, f64),
}

fn area(shape: Shape) -> f64 {
    match shape {
        Shape::Circle(radius) => { return 3.141592653589793 * radius * radius; }
        Shape::Rect(width, height) => { return width * height; }
    }
}
