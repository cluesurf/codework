use std::ops::Add;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
struct Vec2 {
    x: i32,
    y: i32,
}

impl Add for Vec2 {
    type Output = Vec2;
    fn add(self, other: Vec2) -> Vec2 {
        Vec2 {
            x: self.x + other.x,
            y: self.y + other.y,
        }
    }
}

#[kani::proof]
fn verify_operator_overloading() {
    let sum = Vec2 { x: 1, y: 2 } + Vec2 { x: 3, y: 4 };
    assert_eq!(sum, Vec2 { x: 4, y: 6 });
}
