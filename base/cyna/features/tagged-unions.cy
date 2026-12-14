struct Rect {
    width: f64;
    height: f64;
}

union Shape {
    circle: f64;
    rect: Rect;
}

fn area(shape: Shape): f64 {
    switch shape {
        case Shape.circle(radius): return 3.141592653589793 * radius * radius;
        case Shape.rect(rect): return rect.width * rect.height;
    }
}

const a: f64 = area(Shape.rect(Rect{ width: 3.0, height: 4.0 }));
