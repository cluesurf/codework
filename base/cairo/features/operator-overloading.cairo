#[derive(Copy, Drop, Debug, PartialEq)]
struct Vec2 {
    x: i32,
    y: i32,
}

impl Vec2Add of Add<Vec2> {
    fn add(lhs: Vec2, rhs: Vec2) -> Vec2 {
        Vec2 { x: lhs.x + rhs.x, y: lhs.y + rhs.y }
    }
}

fn main() {
    let sum = Vec2 { x: 1, y: 2 } + Vec2 { x: 3, y: 4 };
    assert_eq!(sum, Vec2 { x: 4, y: 6 });
}
