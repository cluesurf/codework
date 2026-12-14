struct Rectangle {
    width: f64;
    height: f64;
}

union Shape {
    circle: f64;
    rectangle: Rectangle;
}

fn area(shape: Shape): f64 {
    switch shape {
        case Shape.circle(radius): return 3.141592653589793 * radius * radius;
        case Shape.rectangle(rect): return rect.width * rect.height;
    }
}

const circle_area: f64 = area(Shape.circle(2.0));
const rect_area: f64 = area(Shape.rectangle(Rectangle{ width: 3.0, height: 4.0 }));
