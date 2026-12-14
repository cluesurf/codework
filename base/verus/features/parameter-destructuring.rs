use vstd::prelude::*;

verus! {

pub struct Point {
    pub x: i64,
    pub y: i64,
}

pub fn manhattan(Point { x, y }: Point) -> (distance: i64)
    requires
        -1_000_000 <= x <= 1_000_000,
        -1_000_000 <= y <= 1_000_000,
    ensures
        distance == (if x < 0 { -x } else { x }) + (if y < 0 { -y } else { y }),
{
    let dx = if x < 0 { -x } else { x };
    let dy = if y < 0 { -y } else { y };
    dx + dy
}

} // verus!

fn main() {
    assert_eq!(manhattan(Point { x: -3, y: 4 }), 7);
    assert_eq!(manhattan(Point { x: 0, y: 5 }), 5);
}
