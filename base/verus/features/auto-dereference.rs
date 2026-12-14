use vstd::prelude::*;

verus! {

pub struct Point {
    pub x: i32,
    pub y: i32,
}

impl Point {
    pub fn sum(&self) -> (total: i32)
        requires
            -1_000_000 <= self.x <= 1_000_000,
            -1_000_000 <= self.y <= 1_000_000,
        ensures
            total == self.x + self.y,
    {
        self.x + self.y
    }
}

pub fn auto_deref_sums() -> (results: (i32, i32))
    ensures
        results == (7, 8),
{
    let boxed = Box::new(Point { x: 3, y: 4 });
    let boxed_ref = &boxed;
    let first = boxed_ref.sum();
    let second = Box::new(Point { x: 10, y: -2 }).sum();
    (first, second)
}

} // verus!

fn main() {
    assert_eq!(auto_deref_sums(), (7, 8));
}
