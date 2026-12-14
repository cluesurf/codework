mod math_internal {
    pub fn clamp(x: i32, low: i32, high: i32) -> i32 {
        if x < low { low } else if x > high { high } else { x }
    }
}

mod prelude {
    pub use super::math_internal::clamp;
}

use prelude::clamp;

#[test]
fn test_reexports() {
    assert_eq(clamp(15, 0, 10), 10);
    assert_eq(clamp(-2, 0, 10), 0);
}
