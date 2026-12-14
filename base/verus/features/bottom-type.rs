use vstd::prelude::*;

verus! {

pub fn positive_or_unreached(n: i32) -> (result: i32)
    requires
        n > 0,
    ensures
        result == n,
{
    if n > 0 {
        n
    } else {
        unreached()
    }
}

} // verus!

pub fn fail(message: &str) -> ! {
    panic!("{message}")
}

pub fn require_positive(n: i32) -> i32 {
    if n > 0 {
        n
    } else {
        fail("expected positive integer")
    }
}

fn main() {
    assert_eq!(require_positive(8), 8);
}
