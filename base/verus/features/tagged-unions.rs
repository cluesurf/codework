use std::f64::consts::PI;
use vstd::prelude::*;

verus! {

pub enum GridShape {
    Circle { radius: u32 },
    Rect { width: u32, height: u32 },
}

pub open spec fn is_rect(shape: GridShape) -> bool {
    match shape {
        GridShape::Circle { .. } => false,
        GridShape::Rect { .. } => true,
    }
}

} // verus!

pub enum Shape {
    Circle { radius: f64 },
    Rect { width: f64, height: f64 },
}

pub fn area(shape: Shape) -> f64 {
    match shape {
        Shape::Circle { radius } => PI * radius * radius,
        Shape::Rect { width, height } => width * height,
    }
}

fn main() {
    assert!((area(Shape::Circle { radius: 2.0 }) - 12.566370614359172).abs() < 1e-9);
    assert_eq!(area(Shape::Rect { width: 3.0, height: 4.0 }), 12.0);
}
