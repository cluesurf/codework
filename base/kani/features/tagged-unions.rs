enum Shape {
    Circle { radius: f64 },
    Rect { width: f64, height: f64 },
}

fn area(shape: &Shape) -> f64 {
    match shape {
        Shape::Circle { radius } => std::f64::consts::PI * radius * radius,
        Shape::Rect { width, height } => width * height,
    }
}

#[kani::proof]
fn verify_tagged_unions() {
    let circle = Shape::Circle { radius: 2.0 };
    let rect = Shape::Rect { width: 3.0, height: 4.0 };
    assert!((area(&circle) - 12.56637).abs() < 1e-4);
    assert_eq!(area(&rect), 12.0);
}
