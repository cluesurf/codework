use vstd::prelude::*;

verus! {

#[derive(Clone, Copy, Debug, PartialEq, Eq, Hash)]
pub struct Point {
    pub x: i32,
    pub y: i32,
}

pub fn with_y(point: Point, new_y: i32) -> (updated: Point)
    ensures
        updated == Point { x: point.x, y: new_y },
{
    Point { y: new_y, ..point }
}

} // verus!

fn main() {
    let origin = Point { x: 3, y: 4 };
    assert_eq!(origin, Point { x: 3, y: 4 });
    let shifted = with_y(origin, 9);
    assert_eq!(shifted, Point { x: 3, y: 9 });
    assert_eq!(format!("{shifted:?}"), "Point { x: 3, y: 9 }");
}
