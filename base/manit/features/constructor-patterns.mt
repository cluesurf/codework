enum Shape {
    Circle(f64),
    Rect(f64, f64),
}

fn area(shape: Shape) -> f64 {
    match shape {
        Shape::Circle(r) => { return 3.141592653589793 * r * r; }
        Shape::Rect(w, h) => { return w * h; }
    }
}
