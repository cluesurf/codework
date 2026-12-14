// Fixed-point scale 100_000 (Cairo uses deterministic integer math, no floats).
const SCALE: u64 = 100_000;
const PI_MICROS: u64 = 3_141_593;

#[derive(Copy, Drop)]
enum Shape {
    Circle: u64,
    Rectangle: (u64, u64),
}

fn area_scaled(shape: Shape) -> u64 {
    match shape {
        Shape::Circle(radius) => (PI_MICROS * radius * radius) / 10,
        Shape::Rectangle((width, height)) => width * height * SCALE,
    }
}

fn main() {
    assert_eq!(area_scaled(Shape::Circle(2)), 1_256_637);
    assert_eq!(area_scaled(Shape::Rectangle((3, 4))), 1_200_000);
}
