mod stats {
    pub fn min(a: i32, b: i32) -> i32 {
        if a < b { a } else { b }
    }

    pub fn max(a: i32, b: i32) -> i32 {
        if a > b { a } else { b }
    }

    pub fn abs(x: i32) -> i32 {
        if x < 0 { -x } else { x }
    }
}

use stats::{min, max};

#[test]
fn test_selective_imports() {
    assert_eq(min(3, 7), 3);
    assert_eq(max(3, 7), 7);
    // abs(-3); // compile error: `abs` is not imported into this scope
}
