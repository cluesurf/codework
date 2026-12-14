use std::ops::Add;

#[derive(Debug, PartialEq)]
struct Vec2 {
    x: i32,
    y: i32,
}

impl Add for Vec2 {
    type Output = Vec2;

    fn add(self, rhs: Vec2) -> Vec2 {
        Vec2 {
            x: self.x + rhs.x,
            y: self.y + rhs.y,
        }
    }
}

fn main() {
    let sum = Vec2 { x: 1, y: 2 } + Vec2 { x: 3, y: 4 };
    println!("{sum:?}");
}
