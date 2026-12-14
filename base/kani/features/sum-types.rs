enum Shape {
    Circle(f64),
    Rectangle(f64, f64),
}

fn area(shape: Shape) -> f64 {
    match shape {
        Shape::Circle(radius) => std::f64::consts::PI * radius * radius,
        Shape::Rectangle(width, height) => width * height,
    }
}

#[kani::proof]
fn verify_sum_types() {
    let circle_area = area(Shape::Circle(2.0));
    assert!((circle_area - 12.56637).abs() < 1e-4);
    assert_eq!(area(Shape::Rectangle(3.0, 4.0)), 12.0);
}
