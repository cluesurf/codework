enum Shape {
    Circle(f64),
    Rect(f64, f64),
}

fn area(shape: Shape) -> f64 {
    return match shape {
        Shape.Circle(r) => 3.141592653589793 * r * r,
        Shape.Rect(w, h) => w * h,
    };
}

fn main() {
    print(area(Shape.Circle(3.0)), " ", area(Shape.Rect(4.0, 5.0)));
}
