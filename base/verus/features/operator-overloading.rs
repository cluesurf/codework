use std::ops::Add;
use vstd::prelude::*;

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Vec2 {
    pub x: i64,
    pub y: i64,
}

impl Add for Vec2 {
    type Output = Vec2;

    fn add(self, rhs: Vec2) -> Vec2 {
        Vec2 { x: self.x + rhs.x, y: self.y + rhs.y }
    }
}

verus! {

pub open spec fn vec2_add(a: Vec2, b: Vec2) -> Vec2 {
    Vec2 { x: (a.x + b.x) as i64, y: (a.y + b.y) as i64 }
}

} // verus!

fn main() {
    let sum = Vec2 { x: 1, y: 2 } + Vec2 { x: 3, y: 4 };
    assert_eq!(sum, Vec2 { x: 4, y: 6 });
}
