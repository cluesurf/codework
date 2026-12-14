use std::panic::Location;
use vstd::prelude::*;

verus! {

pub fn verified_positive(n: i32) -> (value: i32)
    requires
        n > 0,
    ensures
        value == n,
{
    n
}

} // verus!

#[track_caller]
pub fn assert_positive(n: i32) -> (&'static str, u32) {
    assert!(n > 0, "expected positive number");
    let _ = verified_positive(n);
    let loc = Location::caller();
    (loc.file(), loc.line())
}

fn main() {
    let expected_line = line!() + 1;
    let (_file, reported_line) = assert_positive(5);
    assert_eq!(reported_line, expected_line);
}
