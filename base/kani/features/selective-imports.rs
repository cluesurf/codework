mod stats {
    pub fn min(left: i32, right: i32) -> i32 {
        if left < right { left } else { right }
    }

    pub fn max(left: i32, right: i32) -> i32 {
        if left > right { left } else { right }
    }

    #[allow(dead_code)]
    pub fn abs(value: i32) -> i32 {
        value.abs()
    }
}

use stats::{max, min};

#[kani::proof]
fn verify_selective_imports() {
    assert_eq!(min(3, 7), 3);
    assert_eq!(max(3, 7), 7);
    // Calling `abs(-3)` here fails compilation because `abs` was not imported.
}
