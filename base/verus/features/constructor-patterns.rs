use std::f64::consts::PI;
use vstd::prelude::*;

verus! {

pub enum IntShape {
    Square(u32),
    Rect(u32, u32),
}

pub fn int_area(shape: IntShape) -> (result: u64)
    ensures
        match shape {
            IntShape::Square(side) => result == (side as u64) * (side as u64),
            IntShape::Rect(w, h) => result == (w as u64) * (h as u64),
        },
{
    match shape {
        IntShape::Square(side) => (side as u64) * (side as u64),
        IntShape::Rect(width, height) => (width as u64) * (height as u64),
    }
}

} // verus!

pub enum Shape {
    Circle(f64),
    Rect(f64, f64),
}

pub fn area(shape: Shape) -> f64 {
    match shape {
        Shape::Circle(r) => PI * r * r,
        Shape::Rect(w, h) => w * h,
    }
}

fn main() {
    assert_eq!(area(Shape::Rect(3.0, 4.0)), 12.0);
    assert!((area(Shape::Circle(2.0)) - 12.566370614359172).abs() < 1e-9);
}
