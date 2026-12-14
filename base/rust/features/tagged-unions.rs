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
    println!("{:.5} {:.1}", area(&Shape::Circle { radius: 2.0 }), area(&Shape::Rect { width: 3.0, height: 4.0 }));
}
