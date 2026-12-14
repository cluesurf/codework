#![deny(unused_variables)]

use vstd::prelude::*;

verus! {

pub fn compute_area(width: i64, height: i64) -> (area: i64)
    requires
        0 <= width <= 10_000,
        0 <= height <= 10_000,
    ensures
        area == width * height,
{
    // Writing `let extra = width + height;` fails under `unused_variables`.
    let _extra = width + height;
    width * height
}

} // verus!

fn main() {
    assert_eq!(compute_area(6, 7), 42);
}
