mod math_internal {
    pub fn clamp(value: i32, low: i32, high: i32) -> i32 {
        value.clamp(low, high)
    }
}

mod prelude {
    pub use crate::math_internal::clamp;
}

use prelude::clamp;

#[kani::proof]
fn verify_reexports() {
    assert_eq!(clamp(15, 0, 10), 10);
    assert_eq!(clamp(-2, 0, 10), 0);
}
