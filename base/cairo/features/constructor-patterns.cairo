// Fixed-point scale 1_000 (12_000 = 12.000, 12_566 = 12.566).
const SCALE: u64 = 1_000;
const PI_SCALED: u64 = 314_159;

#[derive(Copy, Drop)]
enum Shape {
    Circle: u64,
    Rect: (u64, u64),
}

fn area_millis(shape: Shape) -> u64 {
    match shape {
        Shape::Circle(radius) => (PI_SCALED * radius * radius) / 100,
        Shape::Rect((width, height)) => width * height * SCALE,
    }
}

fn main() {
    assert_eq!(area_millis(Shape::Rect((3, 4))), 12_000);
    assert_eq!(area_millis(Shape::Circle(2)), 12_566);
}
