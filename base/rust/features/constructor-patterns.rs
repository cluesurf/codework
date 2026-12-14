use std::f64::consts::PI;

enum Shape {
    Circle(f64),
    Rect(f64, f64),
}

fn area(shape: Shape) -> f64 {
    match shape {
        Shape::Circle(r) => PI * r * r,
        Shape::Rect(w, h) => w * h,
    }
}

fn main() {
    println!("{:.0} {:.3}", area(Shape::Rect(3.0, 4.0)), area(Shape::Circle(2.0)));
}
