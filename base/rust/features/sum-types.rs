use std::f64::consts::PI;

enum Shape {
    Circle(f64),
    Rectangle { width: f64, height: f64 },
}

fn area(shape: &Shape) -> f64 {
    match shape {
        Shape::Circle(radius) => PI * radius * radius,
        Shape::Rectangle { width, height } => width * height,
    }
}

fn main() {
    println!("{:.5}", area(&Shape::Circle(2.0)));
    println!("{:.1}", area(&Shape::Rectangle { width: 3.0, height: 4.0 }));
}
