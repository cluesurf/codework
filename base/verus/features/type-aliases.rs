use vstd::prelude::*;

verus! {

pub type GridPoint = (i64, i64);

pub fn manhattan_grid(p: GridPoint) -> (distance: i64)
    requires
        -1_000_000 <= p.0 <= 1_000_000,
        -1_000_000 <= p.1 <= 1_000_000,
    ensures
        distance == (if p.0 < 0 { -p.0 } else { p.0 }) + (if p.1 < 0 { -p.1 } else { p.1 }),
{
    (if p.0 < 0 { -p.0 } else { p.0 }) + (if p.1 < 0 { -p.1 } else { p.1 })
}

} // verus!

pub type Point2D = (f64, f64);

pub fn manhattan(p: Point2D) -> f64 {
    p.0.abs() + p.1.abs()
}

fn main() {
    assert_eq!(manhattan((3.0, 4.0)), 7.0);
    assert_eq!(manhattan_grid((3, 4)), 7);
}
