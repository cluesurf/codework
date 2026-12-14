use vstd::prelude::*;

verus! {

pub struct Point {
    pub x: i32,
    pub y: i32,
}

pub fn unpack_values(point: Point, pair: (&'static str, i32)) -> (result: (i32, i32, &'static str, i32))
    ensures
        result == (point.x, point.y, pair.0, pair.1),
{
    let Point { x, y } = point;
    let (name, score) = pair;
    (x, y, name, score)
}

} // verus!

fn main() {
    let unpacked = unpack_values(Point { x: 3, y: 4 }, ("Ada", 42));
    assert_eq!(unpacked, (3, 4, "Ada", 42));
}
