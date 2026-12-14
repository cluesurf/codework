use std::f64::consts::PI;
use vstd::prelude::*;

verus! {

pub enum GridShape {
    Square(u32),
    Rectangle(u32, u32),
}

pub open spec fn grid_area(shape: GridShape) -> int {
    match shape {
        GridShape::Square(side) => side * side,
        GridShape::Rectangle(width, height) => width * height,
    }
}

} // verus!

pub enum Shape {
    Circle(f64),
    Rectangle(f64, f64),
}

pub fn area(shape: Shape) -> f64 {
    match shape {
        Shape::Circle(radius) => PI * radius * radius,
        Shape::Rectangle(width, height) => width * height,
    }
}

fn main() {
    assert!((area(Shape::Circle(2.0)) - 12.566370614359172).abs() < 1e-9);
    assert_eq!(area(Shape::Rectangle(3.0, 4.0)), 12.0);
}
