enum Shape {
    Circle(f64),
    Rect(f64, f64),
}

fn area(shape: &Shape) -> f64 {
    match shape {
        Shape::Circle(radius) => std::f64::consts::PI * radius * radius,
        Shape::Rect(width, height) => width * height,
    }
}

#[kani::proof]
fn verify_constructor_patterns() {
    assert_eq!(area(&Shape::Rect(3.0, 4.0)), 12.0);
    assert!((area(&Shape::Circle(2.0)) - 12.56637).abs() < 1e-4);
}
