mod stats {
    pub fn min(a: i64, b: i64) -> i64 { if a < b { a } else { b } }
    pub fn max(a: i64, b: i64) -> i64 { if a > b { a } else { b } }
    pub fn abs(x: i64) -> i64 { if x < 0 { -x } else { x } }
}

use stats::{min, max};

fn main() {
    assert_eq!(min(3, 7), 3);
    assert_eq!(max(3, 7), 7);
    // abs(-3); // compile error: cannot find function `abs` in this scope
}
