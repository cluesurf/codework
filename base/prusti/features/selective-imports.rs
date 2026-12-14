mod stats {
    pub fn min(a: i32, b: i32) -> i32 { if a < b { a } else { b } }
    pub fn max(a: i32, b: i32) -> i32 { if a > b { a } else { b } }
    #[allow(dead_code)]
    pub fn abs(a: i32) -> i32 { a.abs() }
}

use stats::{max, min};

fn main() {
    assert_eq!(min(3, 7), 3);
    assert_eq!(max(3, 7), 7);
    // Calling `abs(-3)` unqualified is a compile error because `abs` was not imported.
}
