mod stats {
    pub fn min(a: i32, b: i32) -> i32 {
        if a < b { a } else { b }
    }

    pub fn max(a: i32, b: i32) -> i32 {
        if a > b { a } else { b }
    }

    pub fn abs(value: i32) -> i32 {
        if value < 0 { -value } else { value }
    }
}

use stats::{min, max};

fn main() {
    assert_eq!(min(3, 7), 3);
    assert_eq!(max(3, 7), 7);
    // `abs(-3)` is a compile-time unbound identifier error because `abs` was not imported.
}
