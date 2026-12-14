use std::f64::consts::PI;

enum Shape {
    Circle { radius: f64 },
    Rect { width: f64, height: f64 },
}

fn area(shape: &Shape) -> f64 {
    match shape {
        Shape::Circle { radius } => PI * radius * radius,
        Shape::Rect { width, height } => width * height,
    }
}

fn main() {
    assert!((area(&Shape::Circle { radius: 2.0 }) - 12.56637).abs() < 1e-4);
    assert_eq!(area(&Shape::Rect { width: 3.0, height: 4.0 }), 12.0);
}
