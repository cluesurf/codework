use vstd::prelude::*;

pub mod stats {
    use vstd::prelude::*;

    verus! {

    pub fn min(a: i32, b: i32) -> (result: i32)
        ensures
            result == if a <= b { a } else { b },
    {
        if a <= b { a } else { b }
    }

    pub fn max(a: i32, b: i32) -> (result: i32)
        ensures
            result == if a >= b { a } else { b },
    {
        if a >= b { a } else { b }
    }

    pub fn abs(a: i32) -> (result: i32)
        requires
            a > i32::MIN,
        ensures
            result == if a < 0 { -a } else { a },
    {
        if a < 0 { -a } else { a }
    }

    } // verus!
}

use stats::{max, min};

fn main() {
    assert_eq!(min(3, 7), 3);
    assert_eq!(max(3, 7), 7);
    // Calling `abs(-3)` here fails compilation because `abs` was not imported.
}
