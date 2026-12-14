struct Rect {
    w: f64;
    h: f64;
}

union Shape {
    circle: f64;
    rect: Rect;
}

fn area(shape: Shape): f64 {
    switch shape {
        case Shape.circle(r): return 3.141592653589793 * r * r;
        case Shape.rect(box): return box.w * box.h;
    }
}
