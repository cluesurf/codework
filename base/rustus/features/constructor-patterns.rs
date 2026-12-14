enum Shape {
    Circle(f64),
    Rect(f64, f64),
}

fn area(shape: Shape) -> f64 {
    match shape {
        Shape::Circle(r) => 3.14159265 * r * r,
        Shape::Rect(w, h) => w * h,
    }
}

fn main() {
    assert_eq!(area(Shape::Rect(3.0, 4.0)), 12.0);
    assert!((area(Shape::Circle(2.0)) - 12.56637).abs() < 1e-4);
}
